-- =====================================================
-- CONSULTA 01: LISTADO DE TABLAS
-- Objetivo: identificar las tablas y vistas disponibles
-- =====================================================

SELECT
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

-- =====================================================
-- CONSULTA 02: ESTRUCTURA DE LAS TABLAS
-- Objetivo: conocer las columnas y sus tipos de datos
-- =====================================================

SELECT
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;

-- =====================================================
-- CONSULTA 03: VOLUMEN DE DATOS
-- Objetivo: contar cuántos registros contiene cada tabla
-- =====================================================

SELECT
    'hechos' AS tabla,
    COUNT(*) AS total_registros
FROM hechos

UNION ALL

SELECT
    'paises',
    COUNT(*)
FROM paises

UNION ALL

SELECT
    'indicadores',
    COUNT(*)
FROM indicadores

UNION ALL

SELECT
    'anios',
    COUNT(*)
FROM anios;

-- =====================================================
-- CONSULTA 04: COBERTURA TEMPORAL
-- Objetivo: identificar el primer y último año con registros en la tabla de hechos
-- =====================================================

SELECT
    MIN(anio) AS primer_anio,
    MAX(anio) AS ultimo_anio,
    COUNT(DISTINCT anio) AS total_anios
FROM hechos;

-- =====================================================
-- CONSULTA 05: REGISTROS POR AÑO
-- Objetivo: conocer cuántas observaciones existen
-- en cada año de la tabla de hechos
-- =====================================================

SELECT
    anio,
    COUNT(*) AS total_registros
FROM hechos
GROUP BY anio
ORDER BY anio;

-- =====================================================
-- CONSULTA 06: AÑOS CON MÁS Y MENOS REGISTROS
-- Objetivo: identificar los años con mayor y menor
-- cantidad de observaciones
-- =====================================================

SELECT
    anio,
    COUNT(*) AS total_registros
FROM hechos
GROUP BY anio
ORDER BY total_registros ASC
LIMIT 10;

-- =====================================================
-- CONSULTA 07: AÑOS CON MÁS REGISTROS
-- Objetivo: identificar los 10 años con mayor
-- cantidad de observaciones
-- =====================================================

SELECT
    anio,
    COUNT(*) AS total_registros
FROM hechos
GROUP BY anio
ORDER BY total_registros DESC
LIMIT 10;

-- =====================================================
-- CONSULTA 08: PAÍSES Y AGREGADOS
-- Objetivo: distinguir países y territorios de
-- agregados estadísticos
-- =====================================================

SELECT
    es_agregado,
    COUNT(*) AS total_registros
FROM paises
GROUP BY es_agregado
ORDER BY es_agregado;

-- =====================================================
-- CONSULTA 09: REGISTROS POR TIPO DE PAÍS
-- Objetivo: comparar el volumen de observaciones
-- de países y territorios frente a los agregados
-- =====================================================

SELECT
    p.es_agregado,
    COUNT(*) AS total_registros
FROM hechos h
JOIN paises p
    ON h.iso3 = p.iso3
GROUP BY p.es_agregado
ORDER BY p.es_agregado;

-- =====================================================
-- CONSULTA 10: INDICADORES POR TEMA
-- Objetivo: conocer cuántos indicadores tenemos
-- disponibles en cada categoría temática
-- =====================================================

SELECT
    tema,
    COUNT(*) AS total_indicadores
FROM indicadores
GROUP BY tema
ORDER BY total_indicadores DESC;

-- =====================================================
-- CONSULTA 11: CATÁLOGO DE INDICADORES 
-- Objetivo: consultar los indicadores disponibles,
-- sus temas, unidades y sentido de mejora
-- =====================================================

SELECT
    tema,
    nombre,
    unidad,
    mas_alto_es_mejor
FROM indicadores
ORDER BY tema, nombre;

-- =====================================================
-- CONSULTA 12: PAÍSES POR REGIÓN
-- Objetivo: conocer cuántos países y territorios
-- pertenecen a cada región geográfica
-- =====================================================

SELECT
    region,
    COUNT(*) AS total_paises
FROM paises
WHERE es_agregado = false
GROUP BY region
ORDER BY total_paises DESC;

-- =====================================================
-- CONSULTA 13: PAÍSES POR GRUPO DE INGRESOS
-- Objetivo: conocer la distribución de países
-- según su nivel de ingresos
-- =====================================================

SELECT
    grupo_ingresos,
    COUNT(*) AS total_paises
FROM paises
WHERE es_agregado = false
GROUP BY grupo_ingresos
ORDER BY total_paises DESC;

-- =====================================================
-- CONSULTA 14: INTEGRIDAD DE LAS RELACIONES
-- Objetivo: detectar registros de hechos sin
-- correspondencia en las tablas de referencia
-- =====================================================

SELECT
    COUNT(*) AS total_registros,
    COUNT(*) FILTER (
        WHERE p.iso3 IS NULL
    ) AS sin_pais,
    COUNT(*) FILTER (
        WHERE i.codigo IS NULL
    ) AS sin_indicador,
    COUNT(*) FILTER (
        WHERE a.anio IS NULL
    ) AS sin_anio
FROM hechos h
LEFT JOIN paises p
    ON h.iso3 = p.iso3
LEFT JOIN indicadores i
    ON h.codigo_indicador = i.codigo
LEFT JOIN anios a
    ON h.anio = a.anio;