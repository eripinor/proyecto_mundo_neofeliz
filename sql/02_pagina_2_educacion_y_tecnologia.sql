-- PÁGINA 2 - EDUCACIÓN Y TECNOLOGÍA

WITH indicadores_pagina(codigo, indicador) AS (
    VALUES
        ('SE.ADT.LITR.ZS', 'Alfabetización de adultos'),
        ('IT.NET.USER.ZS', 'Usuarios de internet')
)
SELECT
    h.anio,
    ip.indicador,
    h.codigo_indicador AS codigo,
    h.valor,
    i.unidad
FROM hechos AS h
INNER JOIN paises AS p
    ON p.iso3 = h.iso3
INNER JOIN indicadores_pagina AS ip
    ON ip.codigo = h.codigo_indicador
INNER JOIN indicadores AS i
    ON i.codigo = h.codigo_indicador
WHERE p.es_agregado IS TRUE
  AND p.nombre = 'Mundo'
  AND h.anio BETWEEN 2000 AND 2020
ORDER BY
    h.anio,
    ip.indicador;
