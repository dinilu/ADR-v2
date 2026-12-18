################################################################################
# Análisis de datos con R - Máster en Gestión Ambiental y Biodiversidad (UCO)
# Ejercicios de clase del tema 3: Contraste de hipótesis
#
# Fecha:              
#
# Uso de IA: (borra la opción que no corresponda)
#   - No he usado IA en este script.
#   - He usado IA en los bloques marcados con "# IA:" (indico qué le pedí).
################################################################################

# Los ejercicios marcados como (Ampliación) son opcionales.


# Preparación ------------------------------------------------------------------

# Paquetes que necesito (si hace falta alguno, con library())


# Lectura de los datos (rutas relativas a la carpeta del proyecto)



# Parte 1 - t de Student -------------------------------------------------------

# Ejercicio 1
# Carga el fichero de datos mouse_weight.xlsx. Esta tabla de datos tiene los
# pesos de ratones antes (before) y después (after) de aplicarles un
# tratamiento farmacológico. Cada fila es un mismo ratón pesado dos veces.
# a. Usa la función t.test() para comparar los pesos (before y after).
# Guarda el resultado del test estadístico en un objeto llamado myT.
# b. Repite la tarea anterior, pero usando un test de una sola cola
# ("one-sided" test) para comprobar la hipótesis de que after es mayor que
# before.
# c. Ahora asegúrate de que el análisis que has realizado sea de tipo
# pareado. ¿Por qué tiene sentido un test pareado con estos datos?
# d. Calcula la media de before, la de after y la media de las diferencias
# (after - before). ¿Cuántos gramos cambia el peso, en promedio? Consulta
# también el intervalo de confianza del 95 % de la diferencia (myT$conf.int)
# y explica qué significa.
# Proporciona un texto explicativo con tu interpretación de los resultados,
# siguiendo la plantilla de interpretación: resultado, sentido y magnitud de
# la diferencia y conclusión.


# Respuesta: 



# Ejercicio 2
# Repite los apartados c y d del ejercicio 1 (test pareado y medias) con el
# conjunto de datos mouse_weight2.xlsx. Esta tabla tiene resultados
# similares pero utilizando un segundo fármaco.
# No olvides realizar todos los pasos y proporcionar el texto explicando las
# distintas decisiones que tomas, así como la interpretación de los
# resultados.


# Respuesta: 




# Parte 2 - ¿Test paramétrico o no paramétrico? --------------------------------

# Ejercicio 1
# Volvamos a los ratones. Antes de fiarnos del t de Student hay que
# comprobar el supuesto de normalidad. En un test pareado, lo que debe ser
# normal son las diferencias entre las dos medidas de cada ratón, no cada
# variable por separado.
# a. Con mouse_weight2.xlsx, crea un vector diferencias <- after - before y
# usa shapiro.test() para comprobar si sigue una distribución normal. Dibuja
# también su histograma.
# b. Aplica ahora shapiro.test() a before y a after por separado. ¿Llegas a
# la misma conclusión que con las diferencias?
# c. Repite el test pareado del ejercicio 2 de la parte 1 con wilcox.test()
# en lugar de t.test(). ¿Cambia la conclusión?
# d. (Ampliación) Repite los apartados a y c con mouse_weight.xlsx.
# ¿Qué test elegirías finalmente? Justifica tu decisión en un comentario.


# Respuesta: 




# Parte 3 - ANOVA, chi-cuadrado y correlación ----------------------------------

# Ejercicio 1
# Vuelve a usar los datos de pingüinos del tema 2. En tu script solo tienes
# que cargar el paquete:
# a. Usa la función aov() para ajustar una ANOVA y comprobar si la media de
# bill_length_mm y de body_mass_g es significativamente diferente en las
# tres especies de pingüinos (v.gr. Adelie, Chinstrap y Gentoo).
# b. Usa la función summary() para analizar los resultados del análisis de
# varianza y decidir si las medias son diferentes entre los tres grupos.
# Anota el valor de F, sus grados de libertad y la p.
# c. A continuación, usa la función TukeyHSD() para realizar un análisis
# post-hoc de Tukey sobre las diferencias por parejas de especies.
# ¿Qué especies presentan diferencias significativas en cada variable? ¿Qué
# especies no? ¿Qué especie tiene los valores más altos de cada variable?
# d. (Ampliación) Repite el análisis con bill_depth_mm y flipper_length_mm.


# Respuesta: 



# Ejercicio 2
# ¿Es igual la proporción de machos y hembras en las tres especies de
# pingüinos?
# a. Usa table() para hacer la tabla de contingencia de especie (species) y
# sexo (sex), y prop.table() para verla en proporciones dentro de cada
# especie.
# b. Usa chisq.test() para contrastar si la proporción de sexos es la misma
# en las tres especies. Escribe la hipótesis nula y tu conclusión.
# c. (Ampliación) Haz lo mismo con especie e isla (island). ¿Qué te dice el
# aviso que da R, si aparece?


# Respuesta: 



# Ejercicio 3 (Ampliación)
# Usando el conjunto de datos de los pingüinos:
# a. Usa la función cor() para medir la correlación entre las cuatro
# variables (v.gr. bill_length_mm, bill_depth_mm, flipper_length_mm y
# body_mass_g).
# b. Para la pareja de variables con la correlación más alta, usa cor.test()
# para comprobar si es significativa, dibuja su gráfico de dispersión y
# añade un texto con el coeficiente de correlación.
# c. (Ampliación) Haz lo mismo con el resto de parejas de variables.


# Respuesta: 
