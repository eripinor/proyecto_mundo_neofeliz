-- Evolución mundial de esperanza de vida y mortalidad infantil
-- Se utiliza el agregado Mundo, no una media calculada de países.
SELECT i.nombre AS indicador, h.anio, h.valor
FROM hechos h
JOIN paises p ON h.iso3 = p.iso3
JOIN indicadores i ON h.codigo_indicador = i.codigo
WHERE p.nombre = 'Mundo'
  AND p.es_agregado = true
  AND h.codigo_indicador IN ('SP.DYN.LE00.IN', 'SP.DYN.IMRT.IN')
ORDER BY h.anio, i.nombre;
