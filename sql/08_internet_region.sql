-- Porcentaje medio de usuarios de internet por región en 2022
-- Se calcula la media de los países con dato disponible.
SELECT p.region,
       ROUND(AVG(h.valor)::numeric, 1) AS usuarios_internet_pct,
       COUNT(*) AS numero_paises
FROM hechos h
JOIN paises p ON h.iso3 = p.iso3
WHERE h.codigo_indicador = 'IT.NET.USER.ZS'
  AND h.anio = 2022
  AND p.es_agregado = false
GROUP BY p.region
ORDER BY usuarios_internet_pct DESC;
