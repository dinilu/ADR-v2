# Planificación de las sesiones (4 clases de 2 horas)

Nota para el profesor. Quarto no publica este fichero (empieza por `_`).

Supuestos: cerca de 1 minuto por diapositiva con código (algo más en el tema 3, que tiene más conceptos) y los tiempos de práctica que indica cada parte de los ejercicios. Los ejercicios marcados como *(Ampliación)* no cuentan en el tiempo de clase: son para quien termina antes o para casa, y la entrega está completa sin ellos.

| Sesión | Feedback del homework anterior | Explicación | Práctica en clase | Presentar el homework | Total | Margen |
|---|---|---|---|---|---|---|
| 1. Introducción a R | (5 min de presentación del curso y RStudio) | 39 diapositivas de contenido, unos 40 min | 15 + 15 + 25 = 55 min | 5 min | 105 min | 15 min |
| 2. Paquetes, descriptiva y gráficos | 10 min | 25 diapositivas de contenido, unos 27 min | 5 + 10 + 10 + 20 + 5 + 10 = 60 min | 5 min | 102 min | 18 min |
| 3. Contraste de hipótesis | 10 min | 28 diapositivas de contenido, unos 43 min (12 de ellos para "¿Qué es un contraste?") | 20 + 10 + 20 = 50 min | 5 min | 108 min | 12 min |
| 4. Del fichero al resultado | 10 min | 20 diapositivas de contenido, unos 30 min | 15 + 15 + 15 + 10 = 55 min | 5 min | 100 min | 20 min |

Para que la sesión 1 no pierda tiempo, la página de inicio pide crear antes de la clase el proyecto de RStudio y la carpeta `data/` con el Tema 1 descomprimido (R y RStudio ya se instalan con el videotutorial de Moodle).

Reequilibrio tras la evaluación de la versión 2: la estadística descriptiva (3 diapositivas y la parte 5 de los ejercicios de T2) pasa a la sesión 2, y la sesión 3 empieza con 4 diapositivas sobre qué es un contraste (H0, valor p y α, simulación con `rnorm()` y "significativo no es importante"). La correlación se explica y practica en la sesión 2 (diapositiva y ejercicio 5.5 con Mammal data); en T3 queda como ampliación con `cor.test()`. Los datos de Mammal pasan a `Tema 2.zip`.

## Qué se ha condensado

- **Tema 1** (53 diapositivas en el original; 44 tras condensar y 47 tras añadir las que faltaban): vectores numéricos, vectores lógicos, funciones con varios objetos y opciones, y matrices fusionados en menos diapositivas. La diapositiva de Excel (`openxlsx`) pasa al tema 2, donde se explican los paquetes. Ejercicios 1.3, 1.7, 3.3 y 3.7 pasan a ampliación.
- **Tema 2**: instalación desde GitHub en una sola diapositiva (sin ejecutar `install.packages()` al renderizar) y las dos de `plot(x, y)` en una.
- **Tema 3**: el ejercicio 2 de la parte 1 se reduce al test pareado; la parte 2 usa solo `mouse_weight2`; la ANOVA de pingüinos se hace con 2 variables (no 4), y la correlación pasa entera a ampliación.
- **Tema 4**: tibbles, `str_replace`/`str_replace_all`, minúsculas/mayúsculas, `%>%` y nombres de filas fusionados; fuera la diapositiva de `geom_line()` sola. Se pide instalar *tidyverse* antes de clase (aviso en el homework y en las diapositivas del tema 3).

Tras la revisión de concordancia se añadieron diapositivas para lo que ejercicios y homeworks ya pedían sin haberlo explicado: `which()`, filtrar filas, explorar un *data frame* y `apply()` (T1); número de barras con `breaks`, `text()` y `legend()` (T2); `table()`/`tapply()` y `cor()`/`cor.test()` (T3); `if_else()`/`slice_max()`, otros *geoms*, `labs()`, `facet_wrap()` y `ggsave()` (T4). Después se añadieron: `NA` y mensajes de error (T1); ejercicio de `boxplot()`/`barplot()` (T2); Welch y `var.test()`, Kruskal-Wallis e intervalo de confianza dentro de diapositivas ya existentes (T3, sin añadir diapositivas), con su práctica en ejercicios y homework.

Recorte de contenidos avanzados o poco necesarios: fuera `stringr` (4 diapositivas y una parte de ejercicios; `separate()` se queda en `tidyr`), `across()`, nombres de filas y `geom_line()` en T4; barras apiladas, `devtools` y `hexbin` en T2 (sustituido por transparencia con `rgb()`); `ks.test()`, `str()` y `[[ ]]` del objeto del test, y la fila de Friedman en T3; `save.image()` y `q()` en T1. La sesión 4 queda con 25 minutos de margen, que pueden dedicarse a empezar el homework del tema 4 en clase. El cuestionario final se hace en Moodle y el homework final se ha quitado: su párrafo de resultados pasa al homework del tema 4 (Parte 1, ejercicio 6).

## Revisión de contenidos (2026-12-18)

Aprobada por Diego salvo un punto (se mantiene `separate()`). Los modelos lineales y el multivariante los da Joaquín Reyes, así que `lm()` solo aparece como recta de tendencia en un gráfico.

- **Tema 1**: filtrar filas con condiciones y `%in%`, CSV guardados con Excel en español (`sep`, `dec`); matrices reducidas a una diapositiva y su ejercicio a ampliación.
- **Tema 2**: orden nuevo (paquetes, descriptiva, gráficos básicos, personalizar, guardar, correlación) con `sort()`/`order()`; fuera diapositivas superfluas (`type = "l"`, galería de ejemplos, buscar paquetes).
- **Tema 3**: factores y orden de niveles, tabla de contingencia y `chisq.test()`; hipótesis de una y dos colas en una diapositiva. El homework ya no repite `Temp_july` en la parte 2.
- **Tema 4**: sustituye a *Tidyverse* por "Del fichero al resultado": importar (`sep`, `dec`, `na.strings`), comprobar, limpiar (factores, renombrar, `separate()`), unir con `merge()` y analizar, y leer código *tidyverse* que propone la IA. Datos nuevos en `Tema 4.zip` (las parcelas de Maple divididas en clima y suelo, generados con `data/Tema 4/crear_ficheros_tema4.R`). Homework con un análisis completo (presencias + rasgos de Tema 1).

## Si una sesión se alarga

- **Tema 3**: ya tiene margen. Si aun así se alarga, la parte 3 (pingüinos) puede empezarse en clase y terminarse en casa; no recortes el bloque "¿Qué es un contraste?" ni la diapositiva de Shapiro con muestras grandes.
- **Tema 1**: la parte 3 puede cerrarse en el ejercicio 6. El 8 (guardar `Presence.csv`) hace falta para el homework, así que conviene enseñarlo en directo.
- **Tema 2**: si sobra tiempo, úsalo para la comprobación "explícame esta línea" del homework del tema 1 con 3-4 estudiantes.
