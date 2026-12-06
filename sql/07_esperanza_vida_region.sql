-- Esperanza de vida media por región en 2022
-- Se excluyen los agregados y se calcula la media de los países.
SELECT p.region,
       ROUND(AVG(h.valor)::numeric, 1) AS esperanza_vida_media,
       COUNT(*) AS numero_paises
FROM hechos h
JOIN paises p ON h.iso3 = p.iso3
WHERE h.codigo_indicador = 'SP.DYN.LE00.IN'
  AND h.anio = 2022
  AND p.es_agregado = false
GROUP BY p.region
ORDER BY esperanza_vida_media DESC;
