-- Media de emisiones de CO2 per cápita por región en 2022
-- No se suman emisiones per cápita; se calcula la media de países.
SELECT p.region,
       ROUND(AVG(h.valor)::numeric, 2) AS emisiones_co2_per_capita,
       COUNT(*) AS numero_paises
FROM hechos h
JOIN paises p ON h.iso3 = p.iso3
WHERE h.codigo_indicador = 'EN.GHG.CO2.PC.CE.AR5'
  AND h.anio = 2022
  AND p.es_agregado = false
GROUP BY p.region
ORDER BY emisiones_co2_per_capita DESC;
