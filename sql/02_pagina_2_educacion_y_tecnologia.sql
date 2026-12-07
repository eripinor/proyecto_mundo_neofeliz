-- PÁGINA 2 - EDUCACIÓN Y TECNOLOGÍA
-- Base de datos: PostgreSQL (WDI)
-- Periodo de análisis: 2000-2020.
-- Se muestran todos los datos mundiales disponibles dentro del periodo.
-- No se exige que los ocho indicadores tengan dato en todos los años:
-- por ejemplo, Usuarios de internet comienza más tarde.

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
