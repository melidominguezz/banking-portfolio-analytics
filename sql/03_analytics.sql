-- Executive KPIs (counts distinct customers where relevant).
SELECT COUNT(DISTINCT CLIENTE_ID) AS clientes, COUNT(DISTINCT EMPRESA_ID) AS empresas, ROUND(AVG(HABER_UMES),2) AS haber_promedio, ROUND(100.0*AVG(calidad_ok),2) AS calidad_pct FROM cartera_analitica;
-- Opportunity counts overlap: one customer can qualify for several products.
SELECT origen, COUNT(*) AS registros, SUM(op_tarjeta) AS tarjetas, SUM(op_seguro) AS seguros, SUM(op_ahorro) AS ahorro, SUM(CASE WHEN op_tarjeta+op_seguro+op_ahorro>0 THEN 1 ELSE 0 END) AS clientes_con_oportunidad FROM cartera_analitica GROUP BY origen ORDER BY origen;
-- Product penetration by fictional branch.
SELECT SUCURSAL_FICTICIA, COUNT(*) AS clientes, ROUND(100.0*AVG(TARJETA_A),2) AS tarjeta_a_pct, ROUND(100.0*AVG(tiene_seguros),2) AS seguros_pct FROM cartera_analitica GROUP BY SUCURSAL_FICTICIA ORDER BY SUCURSAL_FICTICIA;
-- Monthly history of current cohort; missing income is not zero.
SELECT mes, COUNT(haber) AS clientes_con_haber, ROUND(AVG(haber),2) AS haber_promedio, ROUND(AVG(productos),2) AS productos_promedio FROM historial_mensual GROUP BY mes ORDER BY mes;
-- Exceptions retained for review instead of silently dropping records.
SELECT CLIENTE_ID, completitud, duplicado, integridad, consistencia FROM cartera_analitica WHERE calidad_ok=0 ORDER BY CLIENTE_ID;
