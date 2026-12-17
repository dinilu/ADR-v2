################################################################################
# Análisis de datos con R - Máster en Gestión Ambiental y Biodiversidad (UCO)
# Ejercicios de clase del tema 4: Tidyverse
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



# Parte 1 - Datos ordenados con tidyr ------------------------------------------

# Ejercicio 1
# Lee el fichero Abundance.csv del tema 1 con la función read_csv() (con
# guion bajo) y guárdalo en un objeto llamado abundancia. Compara lo que se
# ve en la consola con lo que obtenías con read.csv(). ¿Qué tipo de objeto
# es ahora?


# Respuesta: 



# Ejercicio 2
# La tabla está en formato "ancho": una columna por sitio. ¿Es una tabla
# tidy? Usa pivot_longer() para convertirla en una tabla "larga" con tres
# columnas: Species, Site y Abundance. Guárdala como abundancia_larga.
# ¿Cuántas filas tiene? ¿Por qué?


# Respuesta: 



# Ejercicio 3
# Usa pivot_wider() para volver a la tabla original a partir de
# abundancia_larga. Comprueba con dim() que tiene las mismas dimensiones que
# abundancia.


# Respuesta: 




# Parte 2 - Texto con stringr --------------------------------------------------

# Ejercicio 1
# Usa separate() para dividir la columna Species de abundancia en dos
# columnas nuevas, Genus (género) y Epithet (epíteto específico). Usa el
# argumento remove = FALSE para conservar también la columna original.


# Respuesta: 



# Ejercicio 2
# Usa table() sobre la columna Genus de la tabla anterior para saber cuántas
# especies hay de cada género. ¿Qué género tiene más especies? (En la parte
# 3 verás count(), que hace lo mismo al estilo de tidyverse).


# Respuesta: 



# Ejercicio 3 (Ampliación)
# Usa str_which() para saber en qué filas de abundancia hay especies del
# género Bromus, y str_replace() para cambiar el texto "Site" por "Sitio_"
# en la columna Site de abundancia_larga.


# Respuesta: 




# Parte 3 - Manipular datos con dplyr ------------------------------------------

# Ejercicio 1
# Usando abundancia_larga y tuberías (|>), calcula para cada especie su
# abundancia media y en cuántos sitios está presente. Ordena el resultado de
# mayor a menor abundancia media. ¿Cuáles son las tres especies más
# abundantes?
# Compara este código con el que usaste en el tema 1 con apply() para
# calcular la abundancia media de cada especie. ¿Cuál te resulta más fácil
# de leer?


# Respuesta: 



# Ejercicio 2
# Lee el fichero Maple data.csv del tema 3 con read_csv(). Quédate solo con
# las parcelas que tienen dato de Temp_july (con filter() y is.na()) y
# calcula, para las parcelas con y sin Acer campestre, el número de
# parcelas, la temperatura media de julio y la mediana del pH.


# Respuesta: 



# Ejercicio 3 (Ampliación)
# Usa mutate() para crear una columna Rango_temp con la diferencia entre la
# temperatura de julio y la de enero. Con select() y arrange(), muestra las
# tres parcelas con mayor rango de temperatura.


# Respuesta: 



# Ejercicio 4
# Crea con mutate() e if_else() una columna Acer que diga "Presente" o
# "Ausente" en lugar de 1 y 0. Guarda el resultado en el mismo objeto (lo
# usarás en la parte 4) y cuenta cuántas parcelas hay de cada tipo con
# count().


# Respuesta: 




# Parte 4 - Gráficos con ggplot2 -----------------------------------------------

# Ejercicio 1
# Con los datos de Maple data.csv y la columna Acer del ejercicio anterior,
# dibuja con ggplot() y geom_histogram() el histograma del pH, coloreando
# las barras según la presencia de Acer campestre.


# Respuesta: 



# Ejercicio 2
# Dibuja la localización de las parcelas (X e Y) con geom_point(),
# coloreando los puntos según la presencia de Acer campestre. Añade títulos
# a los ejes y a la leyenda en castellano con labs().


# Respuesta: 



# Ejercicio 3 (Ampliación)
# Guarda la figura del ejercicio 2 en la carpeta figuras/ de tu proyecto con
# ggsave().
# ¿Qué diferencias ves entre dibujar con ggplot2 y con las funciones de R
# base que usaste en los temas 2 y 3?


# Respuesta: 
