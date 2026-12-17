################################################################################
# Análisis de datos con R - Máster en Gestión Ambiental y Biodiversidad (UCO)
# Homeworks del tema 4: Tidyverse
#
# Fecha de entrega:   
#
# Uso de IA: (borra la opción que no corresponda)
#   - No he usado IA en este script.
#   - He usado IA en los bloques marcados con "# IA:" (indico qué le pedí).
################################################################################

# Antes de entregar (https://dnietolugilde.com/ADR-v2/normas.html):
#   - Trabaja en un proyecto de RStudio; nada de setwd() ni rutas "C:/...".
#   - Nada de install.packages() en el script (solo library()).
#   - Todo el texto que no es código lleva # delante.
#   - Reinicia R (Session > Restart R) y ejecuta el script entero sin errores.


# Preparación ------------------------------------------------------------------

# Paquetes que necesito (si hace falta alguno, con library())


# Lectura de los datos (rutas relativas a la carpeta del proyecto)



# Parte 1 - Los escarabajos, otra vez ------------------------------------------

# Ejercicio 1
# Lee el fichero beetles.xlsx con la función read_excel() del paquete readxl
# (se instala con tidyverse, pero hay que cargarlo aparte con
# library(readxl)).


# Respuesta: 



# Ejercicio 2
# Usa count() y slice_max() para obtener las tres especies con más
# observaciones. Después, usa filter() y el operador %in% para quedarte solo
# con las observaciones de esas tres especies.


# Respuesta: 



# Ejercicio 3
# Con group_by() y summarize(), calcula para cada una de las tres especies
# el número de observaciones y la media y la desviación típica de bio_1.
# Fíjate en los NA (consulta el argumento na.rm).
# ¿Coinciden las tres especies y sus medias con las que obtuviste en el
# homework del tema 3? Si no coinciden, busca el motivo y explícalo.


# Respuesta: 



# Ejercicio 4
# Dibuja con ggplot2 un diagrama de cajas (geom_boxplot()) de bio_1 para las
# tres especies. Usa labs() para que los ejes tengan nombres en castellano y
# con unidades (consulta el diccionario de datos). La figura debe ser
# aceptable para un documento formal.


# Respuesta: 



# Ejercicio 5
# Ajusta de nuevo la ANOVA de bio_1 entre las tres especies (puedes usar
# aov() con la tabla filtrada) y escribe la interpretación con la plantilla:
# F, grados de libertad, p, qué especie vive en sitios más cálidos y cuánto
# más.


# Respuesta: 



# Ejercicio 6
# Escribe un párrafo de resultados (de 5 a 10 líneas, como comentario al
# final de esta parte) tal y como lo pondrías en la sección de resultados de
# un artículo o de tu TFM. Incluye qué encontraste, el sentido y la magnitud
# de las diferencias (medias de cada especie) y el resultado del test entre
# paréntesis, y termina con qué puede significar para estas especies.


# Respuesta: 




# Parte 2 - Una figura con varios paneles --------------------------------------

# Ejercicio 1
# Usa select() y pivot_longer() para pasar bio_1, bio_7 y bio_12 a formato
# largo (una columna variable y otra valor).


# Respuesta: 



# Ejercicio 2
# Con esa tabla, dibuja los diagramas de cajas de las tres variables para
# las tres especies en una sola figura, con un panel por variable. Usa
# facet_wrap() con el argumento scales = "free_y".
# ¿Por qué hace falta scales = "free_y"? ¿Qué especie destaca en cada
# variable? Relaciónalo con lo que sabes del clima de la Península Ibérica.


# Respuesta: 




# Parte 3 - La IA como traductora ----------------------------------------------

# Ejercicio 1
# Elige un bloque de código en R base de alguno de tus homeworks anteriores
# (por ejemplo, el cálculo de medias por grupo o una de tus figuras). Pide a
# una IA que lo traduzca a tidyverse. Pega el resultado en tu script marcado
# con # IA: y la petición que le hiciste.


# Respuesta: 



# Ejercicio 2
# Debajo, explica con tus palabras qué hace cada línea del código traducido.
# Ejecuta las dos versiones y comprueba que dan el mismo resultado; si no es
# así, explica por qué.
# ¿Qué versión te resulta más fácil de leer? ¿Cuál preferirías usar en tu
# TFM? Razona tu respuesta.


# Respuesta: 
