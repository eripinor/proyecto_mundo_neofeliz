-- Esperanza de vida media por grupo de ingresos en 2022
-- Cada país cuenta una vez en el cálculo.
SELECT p.grupo_ingresos,
       ROUND(AVG(h.valor)::numeric, 1) AS esperanza_vida_media,
       COUNT(*) AS numero_paises
FROM hechos h
JOIN paises p ON h.iso3 = p.iso3
WHERE h.codigo_indicador = 'SP.DYN.LE00.IN'
  AND h.anio = 2022
  AND p.es_agregado = false
GROUP BY p.grupo_ingresos
ORDER BY esperanza_vida_media DESC;
