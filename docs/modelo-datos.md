# Modelo de datos

## Modelo lógico de staging SQLite

```mermaid
erDiagram
    EMPRESAS ||..o{ CARTERA : EMPRESA_ID
    CARTERA ||..o| NUEVOS : CLIENTE_ID
    CARTERA ||..o| REMOD : CLIENTE_ID
    CARTERA ||..|| HISTORIAL : CLIENTE_ID
    EMPRESAS {
        TEXT EMPRESA_ID "Identificador lógico"
        TEXT SECTOR
    }
    CARTERA {
        TEXT CLIENTE_ID "Identificador lógico"
        TEXT EMPRESA_ID "Referencia lógica"
        REAL HABER_UMES
        REAL NIVEL_RIESGO
    }
    NUEVOS {
        TEXT CLIENTE_ID "Referencia lógica"
        TEXT ESTADO
    }
    REMOD {
        TEXT CLIENTE_ID "Referencia lógica"
        TEXT TIPO_PLAN
    }
    HISTORIAL {
        TEXT CLIENTE_ID "Referencia lógica"
        REAL HAB_2025_01 "Columna HAB_2025-01"
        REAL PROD_2025_01 "Columna PROD_2025-01"
    }
```

Cardinalidades objetivo, no restricciones físicas. Se muestran campos representativos; el historial contiene doce pares mensuales. Las tablas de staging admiten duplicados y referencias incorrectas para poder detectar y conservar anomalías.

| Tabla | Grano esperado | Filas de referencia |
|---|---|---:|
| empresas | Empresa | 96 |
| cartera | Cliente | 862 |
| nuevos | Cliente en campaña | 70 |
| remod | Cliente en campaña | 505 |
| historial | Cliente, formato ancho | 862 |
| historial_mensual (vista) | Cliente y mes | 10.344 |

Los conteos están documentados en las pruebas automatizadas. Una empresa puede tener muchos clientes y un cliente puede pertenecer a ambas campañas.

## Modelo de Power BI

```mermaid
erDiagram
    CARTERA ||--o{ HISTORIAL : CLIENTE_ID
    CARTERA {
        TEXT CLIENTE_ID "Lado uno"
        TEXT EMPRESA_ID
        INTEGER CALIDAD_OK
        INTEGER OP_TARJETA
        INTEGER OP_SEGURO
        INTEGER OP_AHORRO
    }
    HISTORIAL {
        TEXT CLIENTE_ID "Lado muchos"
        DATE MES
        REAL HABER
        INTEGER PRODUCTOS
    }
```

La consulta Cartera integra los datos de las campañas y empresas, manteniendo una fila por registro de cartera. El historial se transforma a formato largo. La relación activa tiene filtro unidireccional desde Cartera hacia Historial. En la instantánea publicada hay 12 observaciones mensuales por cliente, incluso cuando faltan valores de haber. Si un escenario nuevo tiene clientes duplicados, primero debe resolverse la unicidad o incorporarse una dimensión de clientes.

## Decisiones técnicas

- Las campañas se incorporan mediante pruebas de pertenencia, no mediante un join que multiplique registros.
- La referencia empresarial se considera válida únicamente si existe exactamente una coincidencia.
- Los datos faltantes se conservan como NULL; no se sustituyen por cero.
- Las vistas SQL separan la carga de las reglas analíticas y permiten reproducir los indicadores independientemente de Power BI.

Fuentes: [esquema SQL](../sql/01_schema.sql), [vistas SQL](../sql/02_views.sql), [pruebas](../tests/test_pipeline.py) y [guía de Power BI](../power-bi/GUIA.md).
