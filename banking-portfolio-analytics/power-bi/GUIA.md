# Reproducción del informe en Power BI Desktop

El informe final ya fue construido y abierto en Power BI Desktop; se comprobaron los cuatro indicadores y los filtros. Esta guía permite reproducir el modelo desde los archivos públicos. Las definiciones de `report-source/Report/` son una copia del diseño del informe, no un proyecto PBIP autónomo.

No requiere Excel ni ejecutar PowerShell. Se entregan dos consultas autocontenidas para evitar importar y transformar cinco archivos por separado.

## 1. Cargar cartera

1. En Power BI Desktop, abrir un informe en blanco y seleccionar **Transformar datos**. Si ya existe una consulta `cartera` del CSV, seleccionarla y reutilizarla.
2. Abrir `01_Cartera.m` desde VS Code. Copiar todo su contenido en el **Editor avanzado** de esa consulta (o crear una consulta en blanco si no existe).
3. Cambiar únicamente la ruta de `pRutaDatos` por la ruta absoluta de la carpeta `datos` extraída del ZIP. Ejemplo: `"C:\Proyectos\banking-portfolio-analytics\datos"`. No incluir barra final. Pulsar **Listo**.
4. Renombrar la consulta exactamente `Cartera`. Comprobar 862 filas y que las columnas `CALIDAD_OK`, `OP_TARJETA`, `OP_SEGURO`, `OP_AHORRO` estén presentes.

## 2. Cargar historial

1. Crear una **Consulta en blanco** desde Nuevo origen. Abrir su Editor avanzado.
2. Copiar el contenido de `02_Historial.m`, ajustar la misma ruta de datos y pulsar Listo.
3. Renombrar exactamente `Historial`. Debe tener 10.344 filas (862 × 12), incluidas las observaciones sin haber informado.
4. Pulsar **Cerrar y aplicar**. Si Power BI solicita niveles de privacidad para combinar archivos, utilizar el mismo nivel apropiado para las fuentes sintéticas locales.

## 3. Relación

En la vista Modelo, establecer `Cartera[CLIENTE_ID]` (1) → `Historial[CLIENTE_ID]` (*), relación activa, filtro unidireccional de Cartera a Historial. No duplicar la relación si Power BI ya la detectó. Para escenarios que contengan IDs duplicados, corregirlos o usar una dimensión de clientes separada antes de crear esta relación.

## 4. Medidas

Abrir la vista TMDL, pegar `04_Medidas.tmdl` y pulsar **Aplicar**. Este script incorpora las 16 medidas y sus formatos a la tabla Cartera sin reemplazarla. En la vista Consulta DAX se puede ejecutar `03_Medidas.dax` como comprobación de resultados frente a `docs/resultados.json` (los porcentajes DAX están en escala 0–1).

## 5. Informe ejecutivo

Crear la página `Resumen ejecutivo` con los visuales siguientes. La [captura del informe](../docs/power-bi-dashboard.png) documenta la presentación final.

| Visual | Campos |
|---|---|
| Tarjetas | Clientes, Empresas, Calidad %, Clientes con oportunidad |
| Columnas agrupadas | Oportunidades ahorro, seguro y tarjeta |
| Anillos | Leyenda Cartera[NIVEL_RIESGO]; valores Clientes |
| Líneas | Eje Historial[MES]; valor Haber mensual |
| Segmentadores desplegables | Cartera[CLASIFICACION], Cartera[NIVEL_RIESGO], Cartera[SUCURSAL_FICTICIA] |

Los conteos de oportunidades por producto pueden superponerse. Los segmentadores deben afectar también al historial mediante la relación configurada.

## 6. Validación y distribución

Los cuatro indicadores principales coinciden con SQL (862 clientes, 96 empresas, 98,96 % de calidad y 359 clientes con oportunidad). El informe fue abierto y los filtros se probaron manualmente.

Guardar el PBIX para uso local. La versión pública no incluye el PBIX porque su modelo comprimido puede conservar rutas locales. Para distribuir un PBIX adicional, sustituir ambas rutas `pRutaDatos` por una ruta neutra, revisar los orígenes y metadatos del modelo y guardar una copia. Para actualizar los datos en otra computadora hay que configurar la ruta local de los CSV.
