# Diccionario de datos

Fuente de tipos: [`datos/schema.json`](../datos/schema.json) y [`sql/01_schema.sql`](../sql/01_schema.sql). Las descripciones se basan en los nombres, el generador y las reglas analíticas; los campos sin semántica precisa se indican explícitamente. Todos los datos son sintéticos. Los tipos son de staging SQLite: `REAL` incluye indicadores y conteos; no implica magnitudes continuas. Los campos vacíos se cargan como NULL, no como cero. No hay restricciones físicas PK/FK/NOT NULL en staging.

## cartera

| Campo | Tipo SQLite | Descripción |
|---|---|---|
| `EMPRESA_ID` | TEXT | Identificador ficticio de empresa; referencia lógica a empresas. |
| `EMPRESA` | TEXT | Nombre ficticio de empresa. |
| `CLIENTE_ID` | TEXT | Identificador ficticio de cliente. |
| `CLIENTE` | TEXT | Nombre ficticio de cliente. |
| `NIVEL_RIESGO` | REAL | Nivel numérico de riesgo; la regla restringe valores ≥2. |
| `SECTOR_RESTRINGIDO` | REAL | Indicador de sector restringido (1 = sí). |
| `CLASIFICACION` | TEXT | Categoría comercial. |
| `ANTIGUEDAD_MESES` | REAL | Antigüedad en meses. |
| `HABER_UMES` | REAL | Haber del último mes, importe simulado. |
| `HABER_PROM_U3M` | REAL | Haber promedio de los últimos tres meses, simulado. |
| `CUENTA_USD` | REAL | Indicador de cuenta en dólares. |
| `TARJETA_B` | REAL | Indicador de tarjeta B. |
| `ADICIONALES_B` | REAL | Cantidad de tarjetas adicionales B. |
| `TARJETA_A` | REAL | Indicador de tarjeta A. |
| `SEG_HOGAR` | REAL | Indicador de seguro de hogar. |
| `SEG_RC` | REAL | Indicador de seguro de responsabilidad civil (interpretación de la sigla). |
| `SEG_AUTO` | REAL | Indicador de seguro automotor. |
| `SEG_VIDA` | REAL | Indicador de seguro de vida. |
| `SEG_PROTECCION` | REAL | Indicador de seguro de protección. |
| `SEG_AHORRO` | REAL | Indicador de seguro de ahorro. |
| `SEG_ACCIDENTES` | REAL | Indicador de seguro de accidentes. |
| `CRED_PERSONALES` | REAL | Indicador de crédito personal. |
| `MONTO_ORIGINAL` | REAL | Importe original del crédito. |
| `SALDO_ACTUAL` | REAL | Saldo actual del crédito; no debe superar el original. |
| `PLAZO_FIJO_PESOS` | REAL | Indicador de plazo fijo en pesos. |
| `PLAZO_FIJO_USD` | REAL | Indicador de plazo fijo en dólares. |
| `TIENE_PLAN` | REAL | Indicador de tenencia de plan. |
| `TIPO_PLAN` | TEXT | Categoría del plan. |
| `SUCURSAL_FICTICIA` | REAL | Código numérico de sucursal ficticia. |
| `DEUDA_TARJETA_A` | REAL | Importe de deuda de tarjeta A. |
| `DEUDA_TARJETA_B` | REAL | Importe de deuda de tarjeta B. |
| `USUARIO_ID` | TEXT | Identificador ficticio de usuario. |
| `EJECUTIVO_ID` | TEXT | Identificador ficticio de ejecutivo. |
| `PERSONA_ID` | TEXT | Identificador ficticio de persona. |

## empresas

| Campo | Tipo SQLite | Descripción |
|---|---|---|
| `ORG_ID` | TEXT | Identificador ficticio de organización. |
| `EMPRESA` | TEXT | Nombre ficticio de empresa. |
| `EMPRESA_ID` | TEXT | Identificador ficticio de empresa; referencia lógica a empresas. |
| `NIVEL` | REAL | Nivel numérico empresarial; sin escala de negocio documentada. |
| `CUENTAS_ACTIVAS` | REAL | Cantidad de cuentas activas. |
| `CUENTAS_INACTIVAS` | REAL | Cantidad de cuentas inactivas. |
| `CUENTAS_BLOQUEADAS` | REAL | Cantidad de cuentas bloqueadas. |
| `SECTOR` | TEXT | Categoría de actividad empresarial. |
| `SECTOR_RESTRINGIDO` | REAL | Indicador de sector restringido (1 = sí). |
| `CODIGO` | REAL | Código numérico; significado específico no documentado. |
| `CLASIFICACION` | TEXT | Categoría comercial. |
| `INDICADOR_1` | REAL | Indicador numérico simulado sin definición comercial específica. |
| `INDICADOR_2` | REAL | Indicador numérico simulado sin definición comercial específica. |
| `DEUDA_ENTIDAD` | REAL | Importe simulado de deuda con la entidad. |
| `DEUDA_SISTEMA` | REAL | Importe simulado de deuda en el sistema. |
| `EMPLEADOS_MES` | REAL | Cantidad de empleados del mes. |
| `EMPLEADOS_PROM_3M` | REAL | Promedio de empleados de tres meses. |
| `SUMA_HABERES` | REAL | Suma de haberes. |
| `PROMEDIO_3M` | REAL | Campo de promedio de tres meses; el generador calcula la media de haberes disponibles, no una serie trimestral. |
| `ASALARIADOS` | REAL | Cantidad de asalariados. |
| `FUENTE` | TEXT | Etiqueta de origen de datos. |
| `FECHA_INFO` | TEXT | Fecha de información, almacenada como texto. |
| `EJECUTIVO_ID` | TEXT | Identificador ficticio de ejecutivo. |

## nuevos

| Campo | Tipo SQLite | Descripción |
|---|---|---|
| `EMPRESA_ID` | TEXT | Identificador ficticio de empresa; referencia lógica a empresas. |
| `EMPRESA` | TEXT | Nombre ficticio de empresa. |
| `CLIENTE_ID` | TEXT | Identificador ficticio de cliente. |
| `CLIENTE` | TEXT | Nombre ficticio de cliente. |
| `CLASIFICACION` | TEXT | Categoría comercial. |
| `ANTIGUEDAD_MESES` | REAL | Antigüedad en meses. |
| `HABER_UMES` | REAL | Haber del último mes, importe simulado. |
| `TIENE_PLAN` | REAL | Indicador de tenencia de plan. |
| `ESTADO` | TEXT | Estado de la campaña de nuevos. |

## remod

| Campo | Tipo SQLite | Descripción |
|---|---|---|
| `EMPRESA_ID` | TEXT | Identificador ficticio de empresa; referencia lógica a empresas. |
| `EMPRESA` | TEXT | Nombre ficticio de empresa. |
| `CLIENTE_ID` | TEXT | Identificador ficticio de cliente. |
| `CLIENTE` | TEXT | Nombre ficticio de cliente. |
| `CLASIFICACION` | TEXT | Categoría comercial. |
| `ANTIGUEDAD_MESES` | REAL | Antigüedad en meses. |
| `HABER_UMES` | REAL | Haber del último mes, importe simulado. |
| `TIPO_PLAN` | TEXT | Categoría del plan. |
| `EJECUTIVO_ID` | TEXT | Identificador ficticio de ejecutivo. |
| `PERSONA_ID` | TEXT | Identificador ficticio de persona. |

## historial

| Campo | Tipo SQLite | Descripción |
|---|---|---|
| `CLIENTE_ID` | TEXT | Identificador ficticio de cliente. |
| `HAB_2025-01` | REAL | Haber simulado de 2025-01. |
| `HAB_2025-02` | REAL | Haber simulado de 2025-02. |
| `HAB_2025-03` | REAL | Haber simulado de 2025-03. |
| `HAB_2025-04` | REAL | Haber simulado de 2025-04. |
| `HAB_2025-05` | REAL | Haber simulado de 2025-05. |
| `HAB_2025-06` | REAL | Haber simulado de 2025-06. |
| `HAB_2025-07` | REAL | Haber simulado de 2025-07. |
| `HAB_2025-08` | REAL | Haber simulado de 2025-08. |
| `HAB_2025-09` | REAL | Haber simulado de 2025-09. |
| `HAB_2025-10` | REAL | Haber simulado de 2025-10. |
| `HAB_2025-11` | REAL | Haber simulado de 2025-11. |
| `HAB_2025-12` | REAL | Haber simulado de 2025-12. |
| `PROD_2025-01` | REAL | Cantidad de productos simulada de 2025-01. |
| `PROD_2025-02` | REAL | Cantidad de productos simulada de 2025-02. |
| `PROD_2025-03` | REAL | Cantidad de productos simulada de 2025-03. |
| `PROD_2025-04` | REAL | Cantidad de productos simulada de 2025-04. |
| `PROD_2025-05` | REAL | Cantidad de productos simulada de 2025-05. |
| `PROD_2025-06` | REAL | Cantidad de productos simulada de 2025-06. |
| `PROD_2025-07` | REAL | Cantidad de productos simulada de 2025-07. |
| `PROD_2025-08` | REAL | Cantidad de productos simulada de 2025-08. |
| `PROD_2025-09` | REAL | Cantidad de productos simulada de 2025-09. |
| `PROD_2025-10` | REAL | Cantidad de productos simulada de 2025-10. |
| `PROD_2025-11` | REAL | Cantidad de productos simulada de 2025-11. |
| `PROD_2025-12` | REAL | Cantidad de productos simulada de 2025-12. |

## Campos derivados principales (`cartera_analitica`)

| Campo SQL | Descripción |
|---|---|
| `es_nuevo`, `es_remod` | Pertenencia a campañas (0/1). |
| `coincidencias`, `empresas_ref` | Cantidad de filas coincidentes por cliente y empresa. |
| `sector_ref`, `sector` | Sector de referencia; `sector` solo se informa si la referencia es única. |
| `cant_productos` | Cantidad de 13 tipos de productos con valor positivo. |
| `tiene_seguros` | Indicador de suma positiva de los siete tipos de seguro. |
| `restrictivo` | Exclusión comercial demostrativa por riesgo, sector, clasificación o indicadores de riesgo nulos. |
| `completitud`, `consistencia`, `integridad` | Controles de calidad (1 = aprobado). |
| `duplicado` | Más de una fila para el mismo cliente (1 = alerta). |
| `calidad_ok` | Completitud, consistencia, unicidad e integridad aprobadas. |
| `origen` | Cartera, nuevo, remodulación o ambos. |
| `score`, `segmento_score` | Puntaje y segmento de priorización comercial, no crediticio. |
| `op_tarjeta`, `op_seguro`, `op_ahorro` | Elegibilidad demostrativa por producto (0/1). |

## Vista `historial_mensual`

| Campo | Descripción |
|---|---|
| `CLIENTE_ID` | Referencia lógica al cliente. |
| `mes` | Primer día del mes en formato ISO (texto). |
| `haber` | Haber mensual simulado, admite NULL. |
| `productos` | Cantidad de productos mensual simulada, admite NULL. |

Ver [metodología](metodologia.md) para umbrales y diferencias entre SQL, Excel y Power Query.
