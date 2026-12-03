# UN MUNDO NEO-FELIZ
## Guion e índice de partida del proyecto

**Proyecto:** análisis de datos sobre progreso, condiciones de vida y contradicciones del desarrollo  
**Fuente de datos principal y única:** base de datos del Banco Mundial (World Development Indicators, WDI) facilitada para el proyecto  
**Estado del documento:** marco inicial de investigación. Las preguntas y el periodo están pendientes de validación.

---

## 1. Identidad y planteamiento del proyecto

### Título

# Un mundo neo-feliz

El título alude a *Un mundo feliz*, de Aldous Huxley. Se utiliza como referencia conceptual y literaria para plantear una reflexión crítica sobre el mundo que hemos construido y la relación entre desarrollo y bienestar. No implica que el análisis vaya a demostrar literalmente las ideas de la novela.

### Idea central

A lo largo de las últimas décadas hemos conseguido avances científicos, tecnológicos, económicos y sociales que, en teoría, deberían facilitarnos la vida y mejorar nuestras condiciones de vida.

Sin embargo, esos avances conviven con desigualdades persistentes y costes medioambientales. El proyecto quiere investigar hasta qué punto el progreso material se ha traducido realmente en mejores condiciones de vida.

La intención no es negar los avances ni afirmar de antemano que vivimos peor. Se trata de contrastar esa idea con los datos disponibles.

### Pregunta vertebradora

**¿Hemos construido un mundo mejor o simplemente un mundo más desarrollado?**

---

## 2. Objetivo de investigación

### Objetivo general provisional

Analizar, a partir de los indicadores del Banco Mundial, hasta qué punto el progreso económico, social y tecnológico de las últimas décadas se ha traducido en una mejora de las condiciones de vida, examinando sus desigualdades y sus consecuencias medioambientales.

### Hipótesis de partida

El progreso material y tecnológico no garantiza por sí solo una mejora proporcional de las condiciones de vida. Aunque determinados indicadores pueden mostrar avances, persisten desigualdades y costes que obligan a examinar críticamente cómo se mide el desarrollo.

Esta hipótesis es una orientación inicial, no una conclusión. Los resultados podrán confirmarla, matizarla o contradecirla.

---

## 3. Enfoque del análisis

El proyecto combinará tres perspectivas:

1. **Progreso:** qué avances económicos, sociales, sanitarios, educativos y tecnológicos se han producido.
2. **Desigualdad:** cómo se distribuyen esos avances entre países, regiones y grupos de ingresos.
3. **Contradicciones y costes:** qué problemas o efectos adversos aparecen junto al desarrollo, especialmente en el ámbito medioambiental.

La pregunta que conecta las tres perspectivas es:

**¿Tener más significa necesariamente vivir mejor?**

---

## 4. Guion narrativo e índice de investigación

Esta estructura es provisional. Se concretará cuando revisemos qué indicadores y periodos permiten responder a cada pregunta.

### CAPÍTULO 01. El mundo ha cambiado

**Pregunta principal:** ¿Qué avances hemos conseguido en las últimas décadas?

Ámbitos que se estudiarán:
- Economía y desarrollo.
- Salud y esperanza de vida.
- Educación.
- Tecnología.
- Acceso a servicios básicos.

**Propósito:** establecer una visión de los avances que muestran los indicadores disponibles.

### CAPÍTULO 02. Vivimos mejor, ¿pero todos?

**Pregunta principal:** ¿Se ha repartido el progreso de manera equilibrada?

Ámbitos que se estudiarán:
- Diferencias entre países y regiones.
- Grupos de ingresos.
- Pobreza y desigualdad.
- Diferencias en el acceso a servicios y oportunidades.

**Propósito:** comprobar si los avances han llegado de forma similar a todos los países y grupos.

### CAPÍTULO 03. El precio del desarrollo

**Pregunta principal:** ¿Qué consecuencias medioambientales acompañan al crecimiento?

Ámbitos que se estudiarán:
- Emisiones y contaminación, según los indicadores disponibles.
- Energía.
- Medio ambiente y recursos naturales.
- Relación entre desarrollo económico y presión medioambiental.

**Propósito:** estudiar si el progreso económico y material coincide con costes medioambientales y cómo varían entre países.

### CAPÍTULO 04. Las contradicciones del progreso

**Pregunta principal:** ¿Los avances en unas dimensiones coinciden necesariamente con mejoras en las demás?

Ámbitos que se estudiarán:
- Cruces entre indicadores económicos y sanitarios.
- Cruces entre ingresos y desigualdad.
- Cruces entre desarrollo y variables medioambientales.
- Diferencias entre países con niveles de ingresos distintos.

**Propósito:** identificar relaciones, contrastes y posibles contradicciones entre dimensiones del desarrollo. Las correlaciones no se interpretarán como relaciones de causalidad.

### CAPÍTULO 05. Entonces, ¿vivimos mejor?

**Pregunta principal:** ¿Qué podemos concluir sobre la evolución de las condiciones de vida?

Se recogerán:
- Hallazgos principales.
- Avances identificados.
- Desigualdades persistentes.
- Costes y contradicciones observados.
- Limitaciones de los indicadores y de la investigación.
- Respuesta final, razonada y respaldada por los datos.

**Propósito:** responder a la pregunta vertebradora sin ir más allá de lo que permite afirmar la base de datos.

---

## 5. Fuente de datos y alcance

### Fuente única

La investigación utilizará exclusivamente la base de datos PostgreSQL del Banco Mundial, basada en los **World Development Indicators (WDI)**.

No se incorporarán fuentes externas, encuestas ni otros índices. Si una dimensión no está medida en esta base, se señalará como limitación en lugar de sustituirla por datos de otra procedencia.

### Estructura conocida de la base

| Elemento | Información |
|---|---:|
| Indicadores | 51 |
| Países y territorios | 217 |
| Agregados estadísticos | 48 |
| Entradas en la tabla `paises` | 265 |
| Registros en `hechos` | 512.890 |
| Años disponibles globalmente | 1960–2025 |
| Registros en `anios` | 66 |

La cobertura temporal y geográfica real varía según el indicador y el país. Que la tabla contenga un año no significa que todos los indicadores tengan datos para ese año.

### Tablas principales

- `hechos`: observaciones con país (`iso3`), indicador (`codigo_indicador`), año (`anio`) y valor (`valor`).
- `paises`: información de países y territorios, regiones y grupos de ingresos; identifica agregados mediante `es_agregado`.
- `indicadores`: catálogo, tema, unidad, definición, fuente y orientación del indicador.
- `anios`: años y décadas.

El modelo de Power BI utiliza estas cuatro tablas y sus relaciones:
- `hechos[iso3]` → `paises[iso3]`
- `hechos[codigo_indicador]` → `indicadores[codigo]`
- `hechos[anio]` → `anios[anio]`

Las vistas `v_paises_anio` y `v_ultimo_dato` se retiraron del modelo de Power BI para evitar rutas ambiguas. Siguen siendo objetos de la base de datos.

---

## 6. Periodo de estudio

**Periodo propuesto, todavía pendiente de confirmar: 1990–2025.**

La base contiene datos desde 1960 hasta 2025, pero se propone utilizar 1990–2025 como periodo principal para centrar el análisis en las últimas décadas y reducir parte de las limitaciones de cobertura de los primeros años.

Antes de adoptarlo definitivamente, habrá que comprobar la cobertura de cada indicador. No se debe asumir que todos llegan hasta 2025 ni que tienen observaciones anuales completas.

---

## 7. Límites y criterios metodológicos

### Qué podemos estudiar

Podemos analizar las dimensiones que estén representadas por los indicadores de la base: economía, salud, educación, población, medio ambiente y energía, pobreza y desigualdad, sociedad e instituciones y tecnología.

### Qué no podemos afirmar directamente

La base no mide de forma directa todos los aspectos subjetivos del bienestar. Por tanto, no permite concluir por sí sola:
- si las personas son más o menos felices;
- si disfrutan más o menos de la vida;
- si tienen más tiempo libre;
- si sienten más o menos presión social;
- si su bienestar psicológico ha mejorado o empeorado.

Estos aspectos pueden mencionarse como dimensiones que quedan fuera del alcance del análisis, pero no presentarse como resultados demostrados por los datos.

### Criterios para interpretar los resultados

- No seleccionar indicadores únicamente porque apoyen la hipótesis inicial.
- Distinguir entre países y agregados estadísticos.
- No sumar poblaciones de distintos años ni porcentajes o tasas como si fueran magnitudes acumulables.
- Filtrar por el código del indicador: los valores de distintos indicadores comparten la columna `hechos.valor`.
- Comprobar el año real de cada observación; no asumir que el último año global es el último disponible para todos los indicadores.
- Distinguir unidades y conceptos, por ejemplo, dólares corrientes y dólares PPA.
- No interpretar una correlación como causalidad.
- Tener en cuenta los valores ausentes y la cobertura desigual.
- No presentar una mejora o empeoramiento global sin definir qué países, indicadores y periodos se están comparando.

---

## 8. Método de trabajo

El proyecto se desarrollará por fases. No se harán consultas SQL sin una pregunta de investigación que justifique su utilidad.

1. **Cerrar el marco de investigación:** título, pregunta vertebradora, objetivo, hipótesis y periodo.
2. **Desarrollar las preguntas:** convertir cada capítulo en preguntas concretas y medibles.
3. **Validar la viabilidad:** relacionar cada pregunta con indicadores reales y comprobar su cobertura.
4. **Realizar el análisis exploratorio (EDA):** ejecutar consultas SQL específicas para responder las preguntas.
5. **Interpretar resultados:** registrar hallazgos, límites y posibles explicaciones alternativas.
6. **Construir el modelo y las visualizaciones:** desarrollar el dashboard en Power BI a partir de los resultados.
7. **Redactar conclusiones:** responder a la pregunta central con evidencias, sin exagerar lo que los datos permiten afirmar.
8. **Documentar y publicar:** preparar el proyecto para GitHub como pieza de portfolio profesional.

### Herramientas previstas

- **PostgreSQL y SQL:** consulta y análisis de los datos.
- **VS Code y SQLTools:** entorno de trabajo para las consultas SQL.
- **Power BI Desktop:** modelado y visualización.
- **Git y GitHub:** control de versiones y publicación del proyecto.

Python no se incorporará por obligación. Solo se utilizará si aporta una capacidad analítica que no resolvamos adecuadamente con SQL y Power BI.

---

## 9. Estado actual del trabajo

### Completado

- [x] Conexión a la base PostgreSQL.
- [x] Identificación de tablas y vistas.
- [x] Revisión de la estructura de las tablas.
- [x] Recuento de registros.
- [x] Comprobación de la cobertura temporal global.
- [x] Revisión de registros por año.
- [x] Identificación de países y agregados.
- [x] Distribución de países por región.
- [x] Distribución por grupos de ingresos.
- [x] Revisión del catálogo de indicadores.
- [x] Comprobación de integridad de las relaciones.
- [x] Modelo principal de Power BI con cuatro tablas y tres relaciones.

### Pendiente

- [ ] Confirmar el periodo definitivo de estudio.
- [ ] Cerrar la redacción del objetivo y la hipótesis.
- [ ] Desarrollar las preguntas de investigación de cada capítulo.
- [ ] Vincular cada pregunta con los indicadores concretos.
- [ ] Analizar cobertura y valores ausentes por indicador y país.
- [ ] Ejecutar el EDA orientado a las preguntas.
- [ ] Definir las visualizaciones según los hallazgos.
- [ ] Construir el dashboard.
- [ ] Redactar conclusiones y limitaciones.
- [ ] Preparar README y publicación en GitHub.

---

## 10. Principio rector del proyecto

**Los datos deben guiar las conclusiones, no la conclusión deseada debe guiar la selección de los datos.**

*Un mundo neo-feliz* pretende cuestionar la relación entre progreso y bienestar mediante un análisis riguroso, comprensible y honesto de los indicadores disponibles.
