# Proyecto: Calidad de vida en el mundo

## Cuaderno de exploración SQL (EDA)

------------------------------------------------------------------------

## Consulta 01. Listado de tablas

**Objetivo:** identificar las tablas y vistas disponibles en la base de
datos.

**Resultado:** se encontraron seis objetos: - Tablas: `anios`, `hechos`,
`indicadores` y `paises`. - Vistas: `v_paises_anio` y `v_ultimo_dato`.

**Anotación:** la base de datos contiene cuatro tablas principales y dos
vistas preparadas para facilitar consultas. Las vistas presentan
información derivada de las tablas; no son tablas físicas
independientes.

------------------------------------------------------------------------

## Consulta 02. Estructura de las tablas

**Objetivo:** conocer las columnas y los tipos de datos de las tablas.

**Resultado observado:** la consulta devolvió los nombres de las tablas,
sus columnas y los tipos de datos. Entre los campos identificados
están: - `hechos`: `iso3`, `codigo_indicador`, `anio` y `valor`. -
`indicadores`: `codigo`, `nombre`, `tema`, `unidad` y
`mas_alto_es_mejor`. - `paises`: `iso3`, `nombre`, `es_agregado`,
`region`, `grupo_ingresos`, `capital`, `latitud` y `longitud`. -
`anios`: `anio` y `decada`.

**Anotación:** `hechos` almacena las observaciones y utiliza códigos
para identificar el país y el indicador, además del año y el valor. Las
demás tablas aportan información descriptiva para interpretar esas
observaciones. `boolean` representa valores verdadero/falso;
`double precision` y `numeric` son tipos numéricos.

------------------------------------------------------------------------

## Consulta 03. Volumen de datos

**Objetivo:** contar los registros de cada tabla principal.

**Resultado:**

  Tabla             Registros
  --------------- -----------
  `hechos`            512.890
  `paises`                265
  `indicadores`            51
  `anios`                  66

**Anotación:** la tabla central `hechos` contiene 512.890 observaciones.
El catálogo incluye 265 entradas de países y agregados, 51 indicadores y
66 años. El número de entradas de `paises` no equivale al número de
países independientes porque también incluye agregados estadísticos.

------------------------------------------------------------------------

## Consulta 04. Cobertura temporal global

**Objetivo:** identificar el primer y el último año con registros en
`hechos`, y contar los años distintos.

**Resultado:**

  Métrica            Resultado
  ---------------- -----------
  Primer año              1960
  Último año              2025
  Años distintos            66

**Anotación:** la cobertura temporal global de la tabla `hechos` va de
1960 a 2025 y contiene 66 años distintos. Esto no significa que cada
indicador o país tenga datos para todos esos años; la cobertura puede
variar entre ellos.

------------------------------------------------------------------------

## Consulta 05. Registros por año

**Objetivo:** contar cuántas observaciones hay en cada año.

**Resultado:** la consulta generó una fila por año, ordenada
cronológicamente. La cuadrícula de resultados no se visualizó completa
en la captura.

**Anotación:** esta consulta permite examinar la distribución temporal
completa. Para resumirla sin revisar manualmente las 66 filas se
utilizaron las consultas 06 y 07, que identifican los años con menos y
más registros.

------------------------------------------------------------------------

## Consulta 06. Diez años con menos registros

**Objetivo:** identificar los diez años con menor número de
observaciones.

**Resultado:**

     Año   Registros
  ------ -----------
    1960       3.338
    1961       3.603
    1962       3.629
    1963       3.640
    1964       3.661
    1966       3.739
    1967       3.764
    1968       3.797
    1969       3.811
    2025       3.994

**Anotación:** los primeros años de la serie aparecen entre los que
tienen menos observaciones. También aparece 2025, lo que puede estar
relacionado con una publicación todavía incompleta de algunos
indicadores. Un menor número de registros no significa por sí mismo un
peor resultado social o económico: puede reflejar menor disponibilidad
de datos.

------------------------------------------------------------------------

## Consulta 07. Diez años con más registros

**Objetivo:** identificar los diez años con mayor número de
observaciones.

**Resultado:**

     Año   Registros
  ------ -----------
    2015      11.566
    2010      11.508
    2020      11.428
    2012      11.318
    2014      11.317
    2018      11.294
    2016      11.292
    2017      11.272
    2011      11.261
    2007      11.259

**Anotación:** los diez años con más observaciones se concentran entre
2007 y 2020. En comparación con los primeros años de la serie, el
volumen de datos es considerablemente mayor. Todavía no sabemos si la
diferencia se debe a más países con información, a más indicadores
disponibles o a ambas cosas; habrá que comprobarlo en consultas
posteriores.

------------------------------------------------------------------------

## CONSULTA 08. Países y agregados

**Objetivo:** distinguir las entradas correspondientes a países y territorios de los agregados estadísticos.

**Resultado:**

| Tipo de entrada | Valor de `es_agregado` | Número de registros |
|---|---|---:|
| Países y territorios | `false` | 217 |
| Agregados estadísticos | `true` | 48 |
| **Total** | — | **265** |

**Anotación:** la tabla `paises` contiene 217 países y territorios y 48 agregados estadísticos. Para realizar comparaciones entre países individuales debemos excluir los agregados, utilizando `WHERE es_agregado = false`. Así evitaremos mezclar países con agrupaciones como «Mundo» o «América Latina y el Caribe».

------------------------------------------------------------------------

## CONSULTA 09. Registros por tipo de país

**Objetivo:** comparar el volumen de observaciones de la tabla `hechos` correspondiente a países y territorios frente a los agregados estadísticos.

**Resultado:**

| Tipo de entrada | Valor de `es_agregado` | Número de registros |
|---|---|---:|
| Países y territorios | `false` | 415.833 |
| Agregados estadísticos | `true` | 97.057 |
| **Total** | — | **512.890** |

**Anotación:** de las 512.890 observaciones de `hechos`, 415.833 (aproximadamente el 81 %) corresponden a países y territorios, mientras que 97.057 (aproximadamente el 19 %) pertenecen a agregados estadísticos. Los agregados representan una parte relevante del conjunto de datos; por ello, cuando comparemos países individuales tendremos que excluirlos mediante `WHERE p.es_agregado = false`.

------------------------------------------------------------------------

## CONSULTA 10. Indicadores por tema

**Objetivo:** conocer cómo se distribuyen los 51 indicadores entre las categorías temáticas de la tabla `indicadores`.

**Resultado:**

| Tema | Número de indicadores |
|---|---:|
| Salud | 14 |
| Economía | 11 |
| Población | 7 |
| Medio ambiente y energía | 6 |
| Educación | 5 |
| Pobreza y desigualdad | 3 |
| Sociedad e instituciones | 3 |
| Tecnología | 2 |
| **Total** | **51** |

**Anotación:** los indicadores se concentran principalmente en salud (14) y economía (11), que reúnen 25 de los 51 indicadores. También hay información sobre población, medio ambiente y energía, educación, pobreza y desigualdad, sociedad e instituciones y tecnología. La distribución es desigual: tecnología cuenta con solo dos indicadores, por lo que las conclusiones sobre ese tema tendrán que ser más limitadas.

------------------------------------------------------------------------

## CONSULTA 11. Catálogo de indicadores

**Objetivo:** consultar los 51 indicadores disponibles, sus temas, unidades de medida y si un valor más alto representa una mejora.

**Resultado:**

| Tema | Número de indicadores |
|---|---:|
| Economía | 11 |
| Educación | 5 |
| Medio ambiente y energía | 6 |
| Población | 7 |
| Pobreza y desigualdad | 3 |
| Salud | 14 |
| Sociedad e instituciones | 3 |
| Tecnología | 2 |
| **Total** | **51** |

La consulta devuelve también el nombre y la unidad de cada indicador. El campo `mas_alto_es_mejor` tiene valores definidos para 32 indicadores y aparece sin definir (`NULL`) en 19.

**Anotación:** el catálogo permite identificar qué mide cada indicador y en qué unidad se expresa, información necesaria para interpretar correctamente los análisis. Además, 19 indicadores no tienen definido si un valor más alto es mejor; no debemos asignarles un sentido por nuestra cuenta. En los análisis tendremos que interpretar cada indicador según su definición y unidad, y utilizar el campo `mas_alto_es_mejor` solo cuando esté informado.

------------------------------------------------------------------------

## CONSULTA 12. Países por región

**Objetivo:** conocer cómo se distribuyen los países y territorios entre las regiones geográficas, excluyendo los agregados estadísticos.

**Resultado:**

| Región | Número de países y territorios |
|---|---:|
| Europa y Asia central | 58 |
| África al sur del Sahara | 48 |
| América Latina y el Caribe | 42 |
| Asia oriental y el Pacífico | 37 |
| Oriente Medio, Norte de África, Afganistán y Pakistán | 23 |
| Asia meridional | 6 |
| América del Norte | 3 |
| **Total** | **217** |

**Anotación:** los 217 países y territorios se distribuyen en siete regiones. Europa y Asia central es la región con más entradas (58), seguida de África al sur del Sahara (48) y América Latina y el Caribe (42). América del Norte tiene solo tres entradas en esta clasificación. Esta distribución describe cómo está organizada la base de datos; no representa por sí misma el peso demográfico ni económico de cada región.

------------------------------------------------------------------------

## CONSULTA 13. Países por grupo de ingresos

**Objetivo:** conocer cómo se distribuyen los países y territorios según su grupo de ingresos, excluyendo los agregados estadísticos.

**Resultado:**

| Grupo de ingresos | Número de países y territorios |
|---|---:|
| Ingreso alto | 86 |
| Ingreso mediano alto | 59 |
| Países de ingreso mediano bajo | 47 |
| Países de ingreso bajo | 25 |
| **Total** | **217** |

**Anotación:** el grupo más numeroso es el de ingreso alto (86 países y territorios), seguido del ingreso mediano alto (59), el ingreso mediano bajo (47) y el ingreso bajo (25). Los cuatro grupos reúnen los 217 países y territorios de la base de datos. Esta clasificación será útil para comparar indicadores entre distintos niveles de ingresos, pero no equivale por sí sola a una medida completa de calidad de vida.

------------------------------------------------------------------------

## CONSULTA 14. Integridad de las relaciones

**Objetivo:** comprobar que todos los registros de `hechos` tienen correspondencia en las tablas de referencia: `paises`, `indicadores` y `anios`.

**Resultado:**

| Comprobación | Resultado |
|---|---:|
| Total de registros | 512.890 |
| Registros sin país | 0 |
| Registros sin indicador | 0 |
| Registros sin año | 0 |

**Anotación:** no se han detectado registros huérfanos. Todos los registros de `hechos` encuentran correspondencia en las tres tablas de referencia. Esto respalda la integridad de las relaciones del modelo en los datos actuales. No garantiza por sí solo que todos los valores sean correctos ni que no existan otros problemas de calidad.