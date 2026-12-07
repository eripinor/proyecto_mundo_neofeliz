-- PÁGINA 3 - ENERGÍA Y MEDIOAMBIENTE
-- Base de datos: PostgreSQL (WDI)
-- Periodo de análisis: 2000-2020.
-- Se muestran todos los datos mundiales disponibles dentro del periodo.
-- No se exige que los ocho indicadores tengan dato en todos los años:
-- por ejemplo, Usuarios de internet comienza más tarde.

WITH indicadores_pagina(codigo, indicador) AS (
    VALUES
        ('EG.FEC.RNEW.ZS', 'Energías renovables'),
        ('EN.GHG.CO2.PC.CE.AR5', 'Emisiones de CO2 per cápita')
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
