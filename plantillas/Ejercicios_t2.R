################################################################################
# Análisis de datos con R - Máster en Gestión Ambiental y Biodiversidad (UCO)
# Ejercicios de clase del tema 2: Paquetes, gráficos y estadística descriptiva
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



# Parte 1 - Paquetes -----------------------------------------------------------

# Ejercicio 1
# Instala el paquete palmerpenguins desde la consola de RStudio (no desde el
# script) y cárgalo en tu script con library(). A continuación, escribe
# penguins en tu script y ejecútalo. ¿Qué contiene ese objeto? ¿Cuántas
# filas y columnas tiene?


# Respuesta: 



# Ejercicio 2
# Abre la ayuda del conjunto de datos con ?penguins. ¿En qué unidades está
# la variable body_mass_g? ¿Y bill_length_mm? Ahora reinicia R (Session >
# Restart R) y prueba a ejecutar palmerpenguins::penguins sin cargar el
# paquete. ¿Funciona? ¿Por qué?


# Respuesta: 




# Parte 2 - Gráficos básicos ---------------------------------------------------

# Ejercicio 1
# Dibuja un histograma del vector a que creaste en los Ejercicios de la
# Clase anterior.


# Respuesta: 



# Ejercicio 2
# Cambia el color de las barras del histograma con la opción col y cambia el
# color de los bordes con la opción de border.


# Respuesta: 



# Ejercicio 3
# Con los datos penguins de la parte 1, dibuja un diagrama de cajas
# (boxplot()) de la masa corporal (body_mass_g) de cada especie y un gráfico
# de barras (barplot()) con el número de pingüinos de cada especie. Pon
# nombres en castellano y con unidades a los ejes. ¿Qué especie es la más
# pesada? ¿Cuál tiene más individuos?


# Respuesta: 




# Parte 3 - Personalizar y añadir elementos a un gráfico -----------------------

# Ejercicio 1
# Vuelve a dibujar el histograma del vector a de la parte 2 y usa abline()
# para representar el valor de la media de la distribución como una línea
# vertical punteada.


# Respuesta: 



# Ejercicio 2
# Crea dos variables correlacionadas x e y, usando x <- rnorm (200) e y <- x
# + rnorm (200) y dibuja x vs. y y juega con los parámetros de trazado.


# Respuesta: 



# Ejercicio 3
# Usa la función abline() para incluir una recta de regresión entre las dos
# variables.


# Respuesta: 



# Ejercicio 4
# Genera un nuevo conjunto de datos w correlacionado con x, usando w <- 0.5
# * x + rnorm(200). Añade este nuevo conjunto de datos al gráfico anterior
# pero cambiando el color para que se distingan bien los datos de y y w.
# Además, añade otra recta de regresión entre w y x.


# Respuesta: 



# Ejercicio 5
# Usa par(mfrow = c(1, 2)) para dibujar, uno al lado del otro, el histograma
# de y y el de w. Después, dibuja de nuevo el gráfico de puntos de x frente
# a y. ¿Qué ha pasado? Arréglalo restaurando el área de dibujo.


# Respuesta: 




# Parte 4 - Guardar gráficos ---------------------------------------------------

# Ejercicio 1
# Guarda el gráfico resultante del ejercicio 4 de la parte 3 en un archivo
# de tipo .png dentro de una carpeta figuras/ de tu proyecto.


# Respuesta: 




# Parte 5 - Estadística descriptiva y correlación ------------------------------

# Ejercicio 1
# Carga en R el fichero de datos Mammal data.csv (está en Tema 2.zip). En
# ese fichero tenemos un tabla con las coordenadas geográficas de ciertos
# puntos (Longitud y Latitud), los datos de riqueza de especies de mamíferos
# que hay en cada uno de esos puntos, así como los valores de 19 variables
# bioclimáticas (bio_1 a bio_19) y la elevación media y su desviación
# estandar.
# a. Dibuja las coordenadas geográficas de los puntos con cuadrados cuyo
# tamaño dependa del número de especies de mamíferos: más pequeños donde hay
# menos especies y más grandes donde hay más.
# b. Dibuja el histograma y el diagrama de cajas de la riqueza de mamíferos
# (Mammal). ¿Cómo es la distribución: simétrica o con muchos sitios pobres y
# pocos muy ricos?


# Respuesta: 



# Ejercicio 2
# Calcula el valor medio, la mediana, la desviación típica, el mínimo y el
# máximo de la variable "bio_1". ¿En qué unidades está? (consulta el
# diccionario de datos)


# Respuesta: 



# Ejercicio 3 (Ampliación)
# Usa la función apply() combinada con las funciones min, max y mean para
# calcular los valores mínimos, maximos y medios de las 19 variables
# bioclimáticas (bio_1 a bio_19).


# Respuesta: 



# Ejercicio 4
# Ciertas funciones pueden operar sobre distintos tipos de objetos. Por
# ejemplo, summary si se usa sobre un vector te devuelve los valores
# correspondientes al mínimo, primer cuartil, mediana (segundo cuartil),
# media, tercer cuartil y valor máximo.
# a. Ejecuta la función summary() sobre la variable bio_1 del data.frame de
# datos.
# b. Prueba a ejecutar la función summary() directamente sobre el data.frame
# de datos sin especificar la columna de datos bio_1.
# ¿Concuerdan los datos calculados con los valores calculados en el
# ejercicio 2? ¿Tiene sentido el resultado del comando 4.b?


# Respuesta: 



# Ejercicio 5
# Calcula la correlación entre la riqueza de mamíferos (Mammal) y la
# temperatura media anual (bio_1), y dibuja el gráfico de dispersión de las
# dos variables. ¿La relación es positiva o negativa? ¿Te parece fuerte o
# débil?


# Respuesta: 
