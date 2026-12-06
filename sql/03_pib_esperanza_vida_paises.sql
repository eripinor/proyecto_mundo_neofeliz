-- Comparamos el PIB per cápita (PPA) y la esperanza de vida en 2022
-- Cada punto del gráfico de dispersión representará un país.
-- Excluimos los agregados y la República Centroafricana (CAF)
-- debido a las anomalías detectadas en su serie de esperanza de vida.

SELECT
    p.nombre AS pais,
    p.region,
    p.grupo_ingresos,
    pib.valor AS pib_per_capita_ppa,
    vida.valor AS esperanza_vida
FROM hechos pib

-- Unimos los datos de esperanza de vida del mismo país y año
JOIN hechos vida
    ON pib.iso3 = vida.iso3
    AND pib.anio = vida.anio

-- Incorporamos la información descriptiva de cada país
JOIN paises p
    ON pib.iso3 = p.iso3

WHERE pib.codigo_indicador = 'NY.GDP.PCAP.PP.KD'
    AND vida.codigo_indicador = 'SP.DYN.LE00.IN'

    -- Utilizamos el año común de comparación
    AND pib.anio = 2022

    -- Excluimos los agregados estadísticos
    AND p.es_agregado = false

    -- Excluimos el país con datos anómalos
    AND p.iso3 <> 'CAF'

ORDER BY
    pib.valor DESC;