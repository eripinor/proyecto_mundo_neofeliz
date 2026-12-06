# Un mundo neo-feliz

**Proyecto de análisis de datos y visualización con PostgreSQL y Power BI**

## Descripción

*Un mundo neo-feliz* es un proyecto de análisis de datos desarrollado a partir de los **Indicadores del Desarrollo Mundial (World Development Indicators, WDI)** del Banco Mundial.

El proyecto explora algunos aspectos del desarrollo y de las condiciones de vida en distintos países y regiones: salud, economía, acceso a servicios, conectividad y medio ambiente.

La referencia a *Un mundo feliz*, de Aldous Huxley, funciona como inspiración para plantear una pregunta general: **¿hemos construido un mundo mejor o simplemente un mundo más desarrollado?**

El objetivo no es demostrar una conclusión predeterminada ni medir directamente la felicidad. Se trata de observar qué muestran los indicadores disponibles, identificar diferencias y tendencias, y explicar con rigor qué se puede —y qué no se puede— concluir a partir de ellos.

## Objetivos

- Practicar consultas SQL sobre una base de datos relacional real.
- Preparar y comprobar los datos antes de visualizarlos.
- Aprender a construir gráficos y un panel interactivo en Power BI.
- Comparar tendencias mundiales y diferencias entre países, regiones y grupos de ingresos.
- Comunicar los resultados mediante una presentación apoyada en los gráficos.
- Reconocer las limitaciones de los datos y evitar conclusiones que no estén respaldadas por ellos.

## Fuente y descripción de los datos

La base de datos utilizada contiene indicadores del **Banco Mundial – World Development Indicators (WDI)**.

| Característica | Contenido |
|---|---:|
| Indicadores | 51 |
| Países y territorios | 217 |
| Agregados estadísticos | 48 |
| Registros en la tabla `hechos` | 512.890 |
| Periodo global disponible | 1960–2025 |

La cobertura temporal no es igual para todos los indicadores: cada serie tiene sus propios años disponibles.

**Licencia y atribución:** Banco Mundial, *World Development Indicators*. Los datos se distribuyen bajo licencia Creative Commons Atribución 4.0 (CC BY 4.0). La atribución prevista es: «Fuente: Banco Mundial, Indicadores del Desarrollo Mundial».

## Herramientas utilizadas

- **PostgreSQL 16:** base de datos relacional.
- **SQL:** exploración, selección y preparación de los datos.
- **Visual Studio Code + SQLTools:** entorno utilizado para ejecutar las consultas SQL.
- **Power BI Desktop:** herramienta prevista para crear las visualizaciones y el panel.

## Modelo de datos

La base sigue un esquema en estrella, con una tabla de hechos central y tablas descriptivas relacionadas.

| Tabla | Contenido principal |
|---|---|
| `hechos` | Valores por país, indicador y año: `iso3`, `codigo_indicador`, `anio`, `valor`. |
| `paises` | Nombre, región, grupo de ingresos y clasificación de agregado. |
| `indicadores` | Código, nombre, tema, unidad y definición del indicador. |
| `anios` | Año y década. |

Relaciones utilizadas en el modelo de Power BI:

- `hechos[iso3]` → `paises[iso3]`
- `hechos[codigo_indicador]` → `indicadores[codigo]`
- `hechos[anio]` → `anios[anio]`

Las relaciones son de varios a uno, con filtro cruzado en una sola dirección. Las vistas auxiliares disponibles en la base no forman parte del modelo actual de Power BI.

## Preguntas del proyecto

El análisis se organiza alrededor de cuatro preguntas:

1. **¿Vivimos más y tenemos mejores condiciones de vida?**  
   Evolución mundial de la esperanza de vida, la mortalidad infantil, el acceso a la electricidad y el uso de internet.

2. **¿Los países ricos viven mejor?**  
   Comparación entre PIB per cápita ajustado por paridad de poder adquisitivo (PPA) y esperanza de vida, además de la esperanza de vida media por grupo de ingresos.

3. **¿Estamos pagando un precio por nuestro desarrollo?**  
   Comparación regional de emisiones de CO₂ per cápita y evolución mundial del consumo de energía renovable.

4. **¿Hemos avanzado todos por igual?**  
   Comparación regional de esperanza de vida y uso de internet.

Estas preguntas sirven para orientar la exploración. Las respuestas definitivas se formularán después de analizar las visualizaciones en Power BI.

## Consultas SQL realizadas

Se han preparado ocho consultas SQL. Cada consulta genera el conjunto de datos necesario para una visualización.

| Archivo | Consulta | Objetivo |
|---|---|---|
| `01_esperanza_vida_mortalidad.sql` | Esperanza de vida y mortalidad infantil | Observar la evolución mundial de dos indicadores de salud. |
| `02_electricidad_internet.sql` | Electricidad e internet | Observar la expansión mundial del acceso a electricidad y de la conectividad. |
| `03_pib_esperanza_vida_paises.sql` | PIB PPA y esperanza de vida | Explorar la relación entre riqueza por habitante y esperanza de vida en los países. |
| `04_esperanza_vida_grupo_ingresos.sql` | Esperanza de vida por grupo de ingresos | Comparar la esperanza de vida media de los grupos de ingresos. |
| `05_emisiones_co2_region.sql` | Emisiones de CO₂ por región | Comparar las emisiones medias por persona entre regiones. |
| `06_energia_renovable_mundial.sql` | Energía renovable mundial | Observar la evolución del porcentaje de energía renovable en el consumo final. |
| `07_esperanza_vida_region.sql` | Esperanza de vida por región | Comparar la esperanza de vida media de las regiones. |
| `08_internet_region.sql` | Internet por región | Comparar el porcentaje medio de usuarios de internet entre regiones. |

### Criterios aplicados en las consultas

- Para las series de evolución mundial se ha utilizado el agregado **«Mundo»** de la base de datos.
- Para las comparaciones entre países y regiones se han excluido los agregados estadísticos (`es_agregado = false`).
- Las comparaciones transversales se han realizado con **2022** como año de referencia.
- Las medias por región y grupo de ingresos son medias simples de los países con dato disponible; no están ponderadas por población.
- No se han sustituido los datos ausentes por ceros.
- En la consulta 3 se ha excluido la República Centroafricana (`CAF`) por las anomalías detectadas en su serie de esperanza de vida. La exclusión afecta únicamente a esa comparación y no modifica la base de datos original.

## Resultados de la exploración SQL

Los resultados que se muestran a continuación describen los datos obtenidos en las consultas. No constituyen todavía las conclusiones finales del proyecto.

### 1. Evolución mundial de esperanza de vida y mortalidad infantil

La consulta devuelve 100 registros:

- Esperanza de vida: 1960–2024, 65 observaciones.
- Mortalidad infantil: 1990–2024, 35 observaciones.

En el periodo común **1990–2024**:

- La esperanza de vida mundial pasa de **65,1 años** en 1990 a **73,5 años** en 2024.
- La mortalidad infantil pasa de **64,0** a **27,7 fallecimientos por cada 1.000 nacidos vivos**.

Los valores reflejan una evolución favorable en ambos indicadores durante el periodo común. Se representarán en gráficos separados porque utilizan unidades diferentes.

### 2. Evolución mundial del acceso a electricidad y de internet

La consulta devuelve 48 registros:

- Acceso a la electricidad: 1998–2024, 27 observaciones.
- Usuarios de internet: 2005–2025, 21 observaciones.

En el periodo común **2005–2024**:

- El acceso mundial a electricidad pasa del **80,7 %** en 2005 al **91,9 %** en 2024.
- El uso de internet pasa del **15,6 %** en 2005 al **71,2 %** en 2024.

Los resultados muestran una expansión de ambos servicios. El gráfico comparativo utilizará el periodo común 2005–2024.

### 3. PIB per cápita PPA y esperanza de vida por país

La consulta final devuelve **198 países**, correspondientes a 2022. No contiene valores vacíos ni países duplicados.

- PIB per cápita PPA: aproximadamente **1.028–134.828 dólares internacionales constantes**.
- Esperanza de vida: aproximadamente **53,9–85,7 años**.
- Distribución por grupo de ingresos: 74 países de ingreso alto, 58 de ingreso mediano alto, 46 de ingreso mediano bajo y 20 de ingreso bajo.

El conjunto permite explorar visualmente si existe una asociación entre riqueza por habitante y esperanza de vida. La asociación no demuestra causalidad.

#### Anomalía detectada: República Centroafricana

Al revisar el dato de esperanza de vida de la República Centroafricana se encontraron fuertes oscilaciones entre 2018 y 2024:

| Año | Esperanza de vida |
|---:|---:|
| 2018 | 52,297 |
| 2019 | 31,530 |
| 2020 | 50,596 |
| 2021 | 40,279 |
| 2022 | 18,818 |
| 2023 | 57,408 |
| 2024 | 57,671 |

Por esta razón, el país se ha excluido de la comparación de PIB y esperanza de vida de 2022. La anomalía y el criterio de exclusión deberán mencionarse al explicar el gráfico.

### 4. Esperanza de vida media por grupo de ingresos

Resultado de 2022:

| Grupo de ingresos | Esperanza de vida media | Países incluidos |
|---|---:|---:|
| Ingreso alto | 79,2 años | 86 |
| Ingreso mediano alto | 73,3 años | 59 |
| Ingreso mediano bajo | 67,7 años | 47 |
| Ingreso bajo | 62,0 años | 25 |

En los datos disponibles, la media de esperanza de vida es mayor en los grupos de ingresos más altos. El número de países incluido varía entre grupos.

### 5. Emisiones de CO₂ per cápita por región

Resultado de 2022. Los valores son medias de países dentro de cada región, expresadas en toneladas por persona.

| Región | Media de CO₂ per cápita | Países incluidos |
|---|---:|---:|
| América del Norte | 11,06 | 3 |
| Oriente Medio, Norte de África, Afganistán y Pakistán | 9,17 | 22 |
| Europa y Asia central | 6,17 | 49 |
| Asia oriental y el Pacífico | 6,14 | 37 |
| América Latina y el Caribe | 2,97 | 39 |
| Asia meridional | 1,58 | 6 |
| África al sur del Sahara | 0,92 | 47 |

Se observan diferencias regionales en las emisiones medias por persona. Algunas regiones tienen pocos países con datos disponibles, especialmente América del Norte y Asia meridional.

### 6. Evolución mundial de la energía renovable

La consulta devuelve **31 registros**, correspondientes al periodo **1990–2020**.

- 1990: **16,68 %** del consumo final de energía.
- 2020: **19,74 %**.

El resultado disponible para el agregado mundial termina en 2020, aunque el catálogo del indicador tenga cobertura potencial posterior. El gráfico no se prolongará más allá del último año con dato.

### 7. Esperanza de vida media por región

Resultado de 2022:

| Región | Esperanza de vida media | Países incluidos |
|---|---:|---:|
| América del Norte | 80,2 años | 3 |
| Europa y Asia central | 78,4 años | 58 |
| Oriente Medio, Norte de África, Afganistán y Pakistán | 75,5 años | 23 |
| América Latina y el Caribe | 74,8 años | 42 |
| Asia meridional | 74,5 años | 6 |
| Asia oriental y el Pacífico | 73,6 años | 37 |
| África al sur del Sahara | 63,1 años | 48 |

En esta comparación, América del Norte presenta la media más alta y África al sur del Sahara la más baja. La media de América del Norte se basa en solo tres países con datos.

### 8. Porcentaje de usuarios de internet por región

Resultado de 2022:

| Región | Usuarios de internet | Países incluidos |
|---|---:|---:|
| América del Norte | 93,4 % | 2 |
| Europa y Asia central | 88,1 % | 51 |
| Oriente Medio, Norte de África, Afganistán y Pakistán | 83,9 % | 19 |
| Asia oriental y el Pacífico | 76,1 % | 26 |
| América Latina y el Caribe | 74,3 % | 33 |
| Asia meridional | 60,6 % | 6 |
| África al sur del Sahara | 38,1 % | 45 |

Los resultados muestran diferencias regionales en el uso de internet. La media de América del Norte se basa únicamente en dos países con datos, por lo que debe interpretarse con cautela.

## Periodos que se utilizarán en Power BI

No todos los indicadores tienen cobertura para los mismos años. Para evitar comparaciones desiguales, se han establecido estos periodos:

| Visualización | Periodo |
|---|---|
| Esperanza de vida y mortalidad infantil | 1990–2024 |
| Electricidad e internet | 2005–2024 |
| PIB PPA y esperanza de vida por país | 2022 |
| Esperanza de vida por grupo de ingresos | 2022 |
| Emisiones de CO₂ por región | 2022 |
| Energía renovable mundial | 1990–2020 |
| Esperanza de vida por región | 2022 |
| Internet por región | 2022 |

## Limitaciones y precauciones

- **Cobertura desigual:** no todos los países tienen datos para todos los indicadores y años.
- **Medias simples:** las medias regionales y por grupo de ingresos no están ponderadas por población. Cada país con dato tiene el mismo peso.
- **Agregados:** los registros como «Mundo» o las regiones estadísticas no deben mezclarse con países en comparaciones entre países.
- **Datos anómalos:** se ha excluido CAF de la consulta 3 por las oscilaciones detectadas en su serie de esperanza de vida.
- **Correlación y causalidad:** que dos indicadores evolucionen juntos o estén asociados no demuestra que uno provoque el otro.
- **Alcance de los indicadores:** la base no mide directamente felicidad, satisfacción vital ni bienestar psicológico. El análisis se limita a los indicadores disponibles.

## Estado actual del proyecto

- [x] Exploración inicial de la base de datos.
- [x] Revisión de tablas, dimensiones y relaciones.
- [x] Selección de preguntas de análisis.
- [x] Preparación de las ocho consultas SQL.
- [x] Exportación y revisión de los resultados.
- [x] Comprobación de la anomalía de la República Centroafricana.
- [x] Definición de los periodos de análisis.
- [ ] Construcción de las visualizaciones en Power BI.
- [ ] Diseño y organización del panel.
- [ ] Interpretación final de los resultados.
- [ ] Preparación de la presentación del proyecto.

## Estructura prevista del repositorio

```text
un-mundo-neo-feliz/
│
├── README.md
│
├── sql/
│   ├── 01_esperanza_vida_mortalidad.sql
│   ├── 02_electricidad_internet.sql
│   ├── 03_pib_esperanza_vida_paises.sql
│   ├── 04_esperanza_vida_grupo_ingresos.sql
│   ├── 05_emisiones_co2_region.sql
│   ├── 06_energia_renovable_mundial.sql
│   ├── 07_esperanza_vida_region.sql
│   └── 08_internet_region.sql
│
├── powerbi/
│   └── (archivo .pbix, cuando esté preparado)
│
└── presentacion/
    └── (presentación final del proyecto)
```

La estructura es una propuesta para organizar el repositorio. Los archivos se incorporarán a medida que se complete cada fase.

## Próxima fase

La siguiente fase consiste en construir el panel en Power BI. Se empezará por revisar el modelo y crear las visualizaciones seleccionadas. Después se redactarán las conclusiones a partir de lo que muestren los gráficos, sin anticipar resultados ni atribuir causalidad a las asociaciones observadas.
