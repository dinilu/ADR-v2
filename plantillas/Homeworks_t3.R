################################################################################
# Análisis de datos con R - Máster en Gestión Ambiental y Biodiversidad (UCO)
# Homeworks del tema 3: Contraste de hipótesis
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



# Parte 1 - Gráficos descriptivos ----------------------------------------------

# Ejercicio 1
# Carga estos datos en la sesión de R y explora los datos.
# a. ¿Cuántas parcelas de muestreo hay?
# b. ¿Qué porcentaje de parcelas incluyen la especie Acer campestre?
# c. ¿Hay datos ausentes (NAs) en alguna de las variables?
# d. ¿Cuántos datos faltan para cada variable?.
# e. ¿Cuáles son los valores mínimos, medios y máximos de cada variable
# predictora?


# Respuesta: 



# Ejercicio 2
# Dibuja la localización (coordenadas X e Y) de cada parcela de muestreo.
# Las parcelas que tienen presente a la especie Acer campestre dibújalas de
# color rojo y el resto de parcelas de color gris.


# Respuesta: 



# Ejercicio 3
# Utiliza la siguiente línea de código para dividir el área de gráficos en 6
# partes par(mfrow=c(2, 3)). A continuación dibuja un histograma para cada
# una de las variables abióticas (temperaturas, precipitaciones, pH y C:N
# del suelo).


# Respuesta: 



# Ejercicio 4
# Analizando los gráficos ¿Cuáles de las variables presentarían una
# distribución normal?


# Respuesta: 



# Ejercicio 5
# Ejecuta el código par(mfrow=c(1,1)) para representar un solo gráfico en el
# área de dibujo. A continuación, dibuja el histograma de los valores de la
# variable Temp_jan en los sitios donde no aparece la especie Acer campestre
# poniendo las barras de color gris. Después, dibuja un nuevo histograma
# para la misma variable pero en los sitios en los que sí aparece Acer
# campestre, en esta ocasión pon las barras de color rojo y usa el argumento
# add=T para que dibuje el histograma encima del histograma anterior.


# Respuesta: 



# Ejercicio 6
# Viendo el gráfico ¿Crees que hay diferencias significativas en las
# condiciones de temperatura de enero entre las parcelas donde vive Acer
# campestre de las que no?


# Respuesta: 



# Ejercicio 7
# Repite los ejercicios 5 y 6, pero con la variable pH.


# Respuesta: 




# Parte 2 - Contraste de hipótesis ---------------------------------------------

# Ejercicio 1
# Utiliza la función shapiro.test para comprobar si las distintas variables
# abióticas realmente cumplen el supuesto de normalidad. Escribe un
# comentario en el script indicando para cada variable el valor de "p" y
# cómo interpretas dicho resultado (i.e. ¿consideras que tiene distribución
# normal la variable?).
# Ten en cuenta que hay más de 4.500 parcelas. Con tantos datos,
# shapiro.test() da p < 0,05 ante desviaciones mínimas de la normalidad.
# Compara cada resultado con los histogramas de la parte 1 y con un gráfico
# qqnorm(), y comenta si la desviación te parece importante.


# Respuesta: 



# Ejercicio 2
# Utiliza una función de contraste de hipótesis (i.e. t.test o wilcox.test,
# dependiendo de la normalidad de las variables) para comprobar si alguna de
# las variables analizadas podría explicar la presencia/ausencia de Acer
# campestre. Para ello deberéis indicarle al test los valores de la variable
# en las parcelas con Acer campestre y sin Acer campestre. Escribe un
# comentario en el código indicando si aprecias diferencias significativas
# entre los valores de la variable en los sitios donde está la especie y los
# que no.
# Haz el test para todas las variables **salvo Temp_july**, que revisarás en
# la parte 3. No hace falta interpretarlas todas con el mismo detalle:
# - Para todas las variables, resume los resultados en una tabla como
# comentario, con una fila por variable y estas columnas: test usado,
# estadístico (W o t), p, y mediana (o media) con y sin Acer campestre.
# - Elige las dos variables que te parezcan más interesantes y, para ellas,
# escribe la interpretación completa con la plantilla de interpretación: no
# basta con decir que hay diferencias, indica en qué grupo es mayor la
# variable y cuánto (medias o medianas de cada grupo, con tapply()). Explica
# también por qué las has elegido.
# Si para alguna variable usas t.test(), comprueba antes con var.test() si
# las varianzas de los dos grupos son iguales y explica si mantienes la
# corrección de Welch (la opción por defecto) o usas var.equal = TRUE.


# Respuesta: 



# Ejercicio 3
# Carga el fichero beetles.xlsx. Este conjunto de datos lo he extraído del
# paquete KnowBR y tiene información de observaciones de diferentes especies
# de escarabajos en la Península Ibérica y Baleares. Además, le he
# incorporado los valores de 19 variables bioclimáticas en cada una de las
# observaciones (consulta su significado y unidades en el diccionario de
# datos).
# a. Selecciona las 3 especies de escarabajos más frecuentes en la Península
# Ibérica y filtra el data.frame para quedarte sólo con las filas
# correspondientes a las observaciones de esas tres especies
# b. Utiliza una ANOVA para comparar los valores de la variable bio_1
# (temperatura media anual, en °C) en los sitios en los que se encuentran
# las tres especies. Informa del valor de F, sus grados de libertad y la p
# antes de pasar al test de Tukey.
# ¿Hay diferencias en los valores de temperatura media anual en los que
# viven las tres especies?
# ¿Son significativas esas diferencias?
# ¿Qué especies viven en sitios con temperaturas similares y cuales en
# sitios con temperaturas diferentes?
# c. Repite el ejercicio con las variables bio_7 (rango de temperaturas
# anual) y bio_12 (precipitación anual)
# d. (Ampliación) Repite la comparación de bio_1 con la alternativa no
# paramétrica de la ANOVA, kruskal.test(). ¿Llegas a la misma conclusión?
# ¿Qué test te parece más adecuado para estos datos y por qué?
# No olvides escribir el código y los comentarios con la explicación de tu
# interpretación de los resultados.


# Respuesta: 




# Parte 3 - Revisa este código de IA -------------------------------------------

# Ejercicio 1
# Copia el script en tu fichero debajo de un comentario # Parte 3, ejecútalo
# y localiza los problemas (hay al menos cuatro: en la comprobación de la
# normalidad, en el test, en las medias y en la conclusión).


# Respuesta: 



# Ejercicio 2
# Corrige cada problema y escribe encima de cada corrección un comentario
# que explique qué estaba mal.


# Respuesta: 



# Ejercicio 3
# Escribe la conclusión correcta usando la plantilla de interpretación. ¿Es
# cierto que Acer campestre vive en parcelas con veranos más cálidos?
# Antes de la clase 4: instala el paquete tidyverse desde la consola con
# install.packages("tidyverse") (tarda varios minutos y en clase no hay
# tiempo para hacerlo) y descomprime Tema 4.zip en la carpeta data de tu
# proyecto.


# Respuesta: 
