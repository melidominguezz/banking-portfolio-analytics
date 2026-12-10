# Metodología y diccionario breve

## Modelo de datos

| Tabla | Grano | Relación lógica |
|---|---|---|
| cartera | Un registro por cliente en la instantánea | EMPRESA_ID → empresas |
| empresas | Una fila por empresa | EMPRESA_ID |
| nuevos | Clientes incluidos en campaña de nuevos | CLIENTE_ID → cartera |
| remod | Clientes incluidos en campaña de remodelación | CLIENTE_ID → cartera |
| historial | Una fila por cliente con 12 pares de columnas mensuales | CLIENTE_ID → cartera |
| historial_mensual (vista) | Cliente y mes | CLIENTE_ID → cartera |

El esquema de columnas y tipos está en `datos/schema.json`. Las tablas SQL de staging permiten conservar registros defectuosos; las relaciones se validan mediante consultas en vez de imponer claves foráneas que impedirían cargarlos. Las vistas evitan multiplicar filas al combinar campañas y empresas.

## Reglas analíticas

- Origen: pertenencia a nuevos/remod, ambos o ninguna campaña.
- Restricción demostrativa: nivel de riesgo ≥2, sector restringido, clasificación de restricción o ausencia de los dos indicadores de riesgo.
- Calidad: completitud de empresa, cliente, clasificación e ingreso; unicidad de cliente; una referencia empresarial; antigüedad, ingreso y saldo no negativos, saldo no superior al monto original.
- Scoring: ingreso ≥1.500.000 (25 puntos), antigüedad ≥12 meses (10), sin tarjeta A (15), sin tarjeta B (5), sin seguros (10), sin plazo fijo (15), hasta un producto (20), restricción (-50). Alta ≥50, Media ≥25, Baja resto. Umbrales ficticios y no calibrados.
- Oportunidades: únicamente registros sin alertas y no restringidos. Tarjeta: ingreso ≥1.500.000 y ausencia de alguna tarjeta. Seguro: sin seguros y antigüedad ≥12 meses. Ahorro: ingreso ≥1.500.000 y ausencia de depósitos a plazo.
- Histórico: trayectoria simulada de la cohorte actual, no refleja altas/bajas reales. Las observaciones sin datos se mantienen como nulas y no se interpretan como ingresos cero.

SQL/M utilizan umbrales fijos de referencia; el Excel tiene una hoja de parámetros editable. Para compararlos mantener los valores originales. El control de consistencia SQL/M considera un haber faltante también como inconsistencia, mientras que el Excel puede clasificarlo solo como falta de completitud; el total de registros con alertas se mantiene en esta instantánea. Los resultados SQL de referencia están en `resultados.json`.

## Privacidad y reproducibilidad

Los CSV corresponden a la instantánea sintética de la etapa anterior. `generate_data.py` produce escenarios nuevos a partir de un esquema y una semilla, sin copiar filas de la instantánea ni leer datos reales. Una misma semilla y dimensiones reproducen el escenario nuevo, no necesariamente la instantánea histórica incluida. Los escenarios nuevos son para SQL/M; no actualizan el Excel automáticamente.

La auditoría del paquete Excel no encontró macros, conexiones externas, cachés de tablas dinámicas ni referencias a la entidad original en los XML inspeccionados. Esta verificación estructural no sustituye una auditoría independiente de procedencia ni una revisión humana de material añadido posteriormente.
