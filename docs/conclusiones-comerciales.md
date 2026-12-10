# Conclusiones comerciales de la demostración

Resultados sobre la instantánea sintética publicada en [resultados.json](resultados.json). Las reglas son ilustrativas y no están calibradas con resultados comerciales reales.

| Indicador | Resultado | Interpretación |
|---|---:|---|
| Clientes con alguna oportunidad | 359 / 862 (41,65 %) | Universo inicial de revisión comercial. |
| Ahorro | 211 | Mayor cantidad de coincidencias entre las tres reglas. |
| Seguros | 200 | Segunda categoría por cantidad de coincidencias. |
| Tarjetas | 194 | Tercera categoría por cantidad de coincidencias. |
| Registros con alertas | 9 / 862 (1,04 %) | Requieren revisión de datos antes de considerar una oferta. |

## Lectura y acciones propuestas

- Priorizar el análisis de ahorro por su volumen de coincidencias; no implica que sea el producto más rentable ni que exista demanda efectiva.
- Evitar duplicar contactos: las 605 coincidencias por producto corresponden a 359 clientes distintos en la instantánea. Consolidar oportunidades por cliente antes de diseñar una campaña.
- Utilizar el puntaje como criterio de ordenamiento explicable dentro de la población elegible, sin sustituir los controles de calidad ni las restricciones.
- Revisar los nueve registros con alertas por separado; las reglas excluyen esos registros de las oportunidades.

## Límites

No se observan conversiones, rentabilidad, costos de campaña ni resultados reales. No se puede estimar retorno de inversión ni efectividad predictiva. El historial corresponde a la cohorte actual simulada y no representa altas y bajas reales. Los porcentajes se calculan sobre los 862 clientes de la instantánea y no sobre la población elegible. Los conteos pueden superponerse.

Para reproducir los resultados:

```bash
python scripts/build_database.py --output outputs/revision-comercial
```

Consultar también [metodología](metodologia.md) y [consultas analíticas](../sql/03_analytics.sql).
