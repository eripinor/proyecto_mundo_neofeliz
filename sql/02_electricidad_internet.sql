-- Evolución mundial del acceso a electricidad e internet
-- Ambos indicadores se expresan como porcentaje de población.
SELECT i.nombre AS indicador, h.anio, h.valor
FROM hechos h
JOIN paises p ON h.iso3 = p.iso3
JOIN indicadores i ON h.codigo_indicador = i.codigo
WHERE p.nombre = 'Mundo'
  AND p.es_agregado = true
  AND h.codigo_indicador IN ('EG.ELC.ACCS.ZS', 'IT.NET.USER.ZS')
ORDER BY h.anio, i.nombre;
