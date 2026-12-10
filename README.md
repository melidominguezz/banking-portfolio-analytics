# Banking Portfolio Analytics


[![Data quality tests](https://github.com/melidominguezz/banking-portfolio-analytics/actions/workflows/tests.yml/badge.svg)](https://github.com/melidominguezz/banking-portfolio-analytics/actions/workflows/tests.yml)
![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?logo=python&logoColor=white)
![SQLite](https://img.shields.io/badge/Database-SQLite-003B57?logo=sqlite)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811)
![Data](https://img.shields.io/badge/Data-Synthetic-2E7D32)


Proyecto de análisis de datos y Business Intelligence aplicado a una cartera bancaria ficticia. Integra una base de clientes, empresas, productos e historial mensual para detectar oportunidades comerciales y evaluar la calidad de los datos.

**Datos de demostración:** 862 clientes, 96 empresas y 12 meses de historial simulado. No representa clientes, operaciones ni decisiones de una entidad real.

## Dashboard de Power BI

![Dashboard ejecutivo de Power BI](docs/power-bi-dashboard.png)

Informe interactivo de una página con cuatro indicadores, oportunidades por producto, distribución por riesgo, evolución mensual de haberes y tres segmentadores (clasificación, riesgo y sucursal). El informe fue abierto y sus filtros comprobados en Power BI Desktop.

[Ver resultados SQL](docs/resumen.png) · [Guía de reproducción de Power BI](power-bi/GUIA.md)

## Objetivos

- Analizar la composición de la cartera y la penetración de productos.
- Identificar oportunidades comerciales mediante reglas explicables.
- Detectar registros incompletos, duplicados, inconsistencias e incumplimientos de integridad referencial.
- Automatizar la generación, importación y transformación de datos.
- Construir indicadores reproducibles en diferentes herramientas analíticas.

## Arquitectura

```mermaid
flowchart LR
    A[CSV sintéticos] --> B[Python y SQLite]
    A --> C[Power Query M]
    B --> D[Vistas SQL y métricas]
    C --> E[Modelo Power BI y DAX]
    A --> F[Excel: copia analítica]
    B --> G[Pruebas automáticas]
    G --> H[GitHub Actions]
```

Las ramas SQL, Power Query y Excel utilizan la misma instantánea de datos incluida. Excel es una copia analítica independiente, no se sincroniza automáticamente con los CSV. El generador permite crear escenarios adicionales sin sustituir la instantánea publicada.

## Documentación técnica

- [Diccionario de datos](docs/diccionario-datos.md): columnas, tipos y campos derivados.
- [Modelo de datos](docs/modelo-datos.md): diagramas entidad-relación, granularidad y decisiones de integración.
- [Conclusiones comerciales](docs/conclusiones-comerciales.md): interpretación de resultados sintéticos y límites.

## Tecnologías

| Tecnología | Uso |
|---|---|
| Excel | Dashboard, filtros, fórmulas, histórico y scoring parametrizable |
| Power Query (M) | Importación, tipado, limpieza, cruces y controles de calidad |
| SQLite / SQL | Modelo relacional lógico, vistas analíticas y consultas |
| Python | Generación reproducible de datos, carga y pruebas |
| Power BI / DAX | Modelo de dos tablas, 16 medidas DAX y dashboard interactivo validado |
| GitHub Actions | Workflow de pruebas automáticas |

## Resultados de referencia

Resultados obtenidos ejecutando SQL sobre la instantánea incluida:

| Indicador | Resultado |
|---|---:|
| Clientes | 862 |
| Empresas | 96 |
| Registros sin alertas | 853 |
| Calidad de registros | 98,96 % |
| Clientes con oportunidades | 359 |
| Oportunidades de tarjetas | 194 |
| Oportunidades de seguros | 200 |
| Oportunidades de ahorro | 211 |

Los conteos por producto pueden superponerse. Las nueve anomalías son intencionales y se conservan para evidenciar los controles. El scoring es una regla demostrativa de priorización comercial, no un modelo de riesgo crediticio ni una recomendación financiera.

## Ejecutar el proyecto

Requiere Python 3.10+ para la parte SQL y las pruebas; no requiere dependencias externas.

```bash
python scripts/build_database.py
python -m unittest discover -s tests -v
```

La ejecución crea `outputs/cartera.sqlite`, `resumen.json` y dos CSV analíticos. Para repetirla, utilizar otro directorio de salida con `--output` o eliminar previamente la base generada. Las consultas exploratorias están en `sql/03_analytics.sql`.

Para generar otro escenario independiente:

```bash
python scripts/generate_data.py --seed 123 --output outputs/escenario
python scripts/build_database.py --data-dir outputs/escenario --output outputs/analisis-escenario
```

## Visualización

- **Excel:** abrir `excel/Banking_Portfolio_Analytics.xlsx`. El archivo contiene los datos y sus fórmulas. Requiere un entorno compatible con Excel para validar todas sus funciones; Sheets puede presentar diferencias de compatibilidad.
- **Power BI:** seguir [la guía de integración](power-bi/GUIA.md). El informe se construyó y validó en Power BI Desktop. Se incluyen consultas M, medidas DAX/TMDL, definiciones JSON del informe y una captura del resultado. El PBIX local no se publica porque contiene un modelo binario comprimido con rutas de origen que no se pudieron auditar íntegramente.
- **SQL:** las vistas analíticas permiten reproducir los indicadores sin Excel ni Power BI.

## Organización

```text
datos/             CSV sintéticos y esquema
excel/             Libro de análisis
power-query/       Consultas M modulares
power-bi/          Consultas M, medidas DAX/TMDL y definiciones del informe
sql/               Tablas, vistas y consultas analíticas
scripts/           Generador y carga SQLite
tests/             Pruebas de calidad y reproducibilidad
docs/              Resultados y metodología
.github/workflows/ Integración continua
```

## Validación y límites

Las nueve pruebas de Python/SQLite pasaron localmente. Se incluyen pruebas de conteos, unicidad, integridad, reglas comerciales, historial y generación reproducible. El workflow de GitHub Actions ejecuta automáticamente las pruebas de calidad de datos ante cambios en el repositorio. Las nueve pruebas automatizadas se ejecutaron satisfactoriamente.

Las consultas M se ejecutaron en Power BI Desktop, se incorporaron las 16 medidas DAX mediante TMDL y se verificaron los cuatro indicadores principales contra SQL. La autora comprobó la interacción de los filtros. No se ha realizado una prueba exhaustiva de todas las medidas ni de todos los escenarios. El archivo Excel se conserva de la etapa anterior; no se garantiza la actualización automática de sus rangos al añadir filas. Ver [metodología](docs/metodologia.md) para conocer los supuestos y diferencias de implementación.

## Privacidad

La instantánea utilizada es la versión sintética preparada para la demostración. Los identificadores y nombres son ficticios; el generador crea escenarios independientemente y no necesita ninguna fuente bancaria. El paquete público excluye el PBIX binario y el archivo bancario original. Se revisaron las fuentes de texto y la estructura del Excel; la revisión no constituye una auditoría independiente de procedencia. No debe incorporarse información real al proyecto público.
