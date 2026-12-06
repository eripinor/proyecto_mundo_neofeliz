-- Evolución mundial del consumo de energía renovable
-- Se utiliza el agregado Mundo de la base de datos.
SELECT h.anio, h.valor AS energia_renovable_pct
FROM hechos h
JOIN paises p ON h.iso3 = p.iso3
WHERE p.nombre = 'Mundo'
  AND p.es_agregado = true
  AND h.codigo_indicador = 'EG.FEC.RNEW.ZS'
ORDER BY h.anio;
