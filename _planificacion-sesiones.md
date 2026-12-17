# Planificación de las sesiones (4 clases de 2 horas)

Nota para el profesor. Quarto no publica este fichero (empieza por `_`).

Supuestos: cerca de 1 minuto por diapositiva con código (algo más en el tema 3, que tiene más conceptos) y los tiempos de práctica que indica cada parte de los ejercicios. Los ejercicios marcados como *(Ampliación)* no cuentan en el tiempo de clase: son para quien termina antes o para casa, y la entrega está completa sin ellos.

| Sesión | Feedback del homework anterior | Explicación | Práctica en clase | Presentar el homework | Total | Margen |
|---|---|---|---|---|---|---|
| 1. Introducción a R | (5 min de presentación del curso y RStudio) | 44 diapositivas, unos 45 min | 20 + 15 + 25 = 60 min | 5 min | 115 min | 5 min |
| 2. Paquetes y gráficos | 10 min | 33 diapositivas, unos 35 min | 5 + 10 + 15 + 5 = 35 min | 5 min | 85 min | 35 min |
| 3. Descriptiva y contraste | 10 min | 33 diapositivas, unos 45 min | 10 + 20 + 10 + 20 = 60 min | 5 min | 120 min | 0 min |
| 4. Tidyverse | 10 min | 36 diapositivas, unos 35 min | 10 + 10 + 15 + 15 = 50 min | 10 min (incluye el homework final) | 105 min | 15 min |

## Qué se ha condensado

- **Tema 1** (de 53 a 44 diapositivas respecto al original): vectores numéricos, vectores lógicos, funciones con varios objetos y opciones, y matrices fusionados en menos diapositivas. La diapositiva de Excel (`openxlsx`) pasa al tema 2, donde se explican los paquetes. Ejercicios 1.3, 1.7, 3.3 y 3.7 pasan a ampliación.
- **Tema 2**: instalación desde GitHub en una sola diapositiva (sin ejecutar `install.packages()` al renderizar) y las dos de `plot(x, y)` en una.
- **Tema 3**: es la sesión más justa. El ejercicio 2 de la parte 2 se reduce al test pareado; la parte 3 usa solo `mouse_weight2`; la ANOVA de pingüinos se hace con 2 variables (no 4), y la correlación con un solo gráfico. El resto pasa a ampliación.
- **Tema 4**: tibbles, `str_replace`/`str_replace_all`, minúsculas/mayúsculas, `%>%` y nombres de filas fusionados; fuera la diapositiva de `geom_line()` sola. Se pide instalar *tidyverse* antes de clase (aviso en el homework y en las diapositivas del tema 3).

## Si una sesión se alarga

- **Tema 3**: la diapositiva de Shapiro con muestras grandes puede quedarse para casa, porque el homework la trabaja con los datos de Acer. Si hace falta, la parte 4 (pingüinos) puede empezarse en clase y terminarse en casa.
- **Tema 1**: la parte 3 puede cerrarse en el ejercicio 6. El 8 (guardar `Presence.csv`) hace falta para el homework, así que conviene enseñarlo en directo.
- **Tema 2**: tiene margen. Puede usarse para la demostración en directo de un error típico de la IA o para la comprobación "explícame esta línea" del homework del tema 1.
