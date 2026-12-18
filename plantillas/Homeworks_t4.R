################################################################################
# Análisis de datos con R - Máster en Gestión Ambiental y Biodiversidad (UCO)
# Homeworks del tema 4: Del fichero al resultado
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



# Parte 1 - Preparar los datos -------------------------------------------------

# Ejercicio 1
# Lee los dos ficheros y comprueba con str(), dim() y colSums(is.na()) cómo
# se han leído.


# Respuesta: 



# Ejercicio 2
# A partir de Test Presences.csv, crea un data frame llamado ocupacion con
# dos columnas: Species y n_sitios, el número de sitios en los que está
# presente cada especie.


# Respuesta: 



# Ejercicio 3
# Une ocupacion y los rasgos con merge() por la columna Species. ¿Cuántas
# especies hay en cada tabla y cuántas en la tabla combinada?


# Respuesta: 



# Ejercicio 4
# Usa %in% para averiguar qué especies de una tabla no están en la otra.
# Entre ellas hay una que en realidad sí está, pero con el nombre mal
# escrito en uno de los ficheros: encuéntrala, corrige el nombre en R (no en
# el fichero original) y vuelve a unir las tablas.
# ¿Por qué es peligroso que merge() pierda filas sin avisar? ¿Cómo lo
# comprobarías siempre en tus propios datos?


# Respuesta: 




# Parte 2 - Figura y contraste -------------------------------------------------

# Ejercicio 1
# Dibuja un gráfico de dispersión de la altura (Height, eje x) frente al
# número de sitios ocupados (n_sitios, eje y), aceptable para un documento
# formal: ejes en castellano, con unidades o escala (la altura está en
# escala logarítmica, mira el diccionario de datos). Guárdalo en la carpeta
# figuras/ de tu proyecto.


# Respuesta: 



# Ejercicio 2
# Elige el test adecuado para comprobar si hay relación entre las dos
# variables y justifica la elección en un comentario (tipo de variables,
# normalidad).


# Respuesta: 



# Ejercicio 3 (Ampliación)
# Repite la figura y el test con SLA y con Leaf.Mass.


# Respuesta: 




# Parte 3 - El párrafo de resultados -------------------------------------------

# Ejercicio 1
# Escribe un párrafo de resultados (de 5 a 10 líneas, como comentario al
# final del script) tal y como lo pondrías en la sección de resultados de un
# artículo o de tu TFM. Incluye cuántas especies analizaste (y por qué no
# todas), el coeficiente de correlación y la p entre paréntesis, el sentido
# y la fuerza de la relación, y qué puede significar para estas especies.


# Respuesta: 




# Parte 4 - Revisa el código de la IA ------------------------------------------

# Ejercicio 1
# Pide a una IA que haga la parte 1 (calcular la ocupación y unir las
# tablas) con tidyverse. Pega el código en tu script marcado con # IA:,
# junto con la petición que le hiciste.


# Respuesta: 



# Ejercicio 2
# Escribe encima de cada línea qué hace, ejecútalo y comprueba si obtiene el
# mismo número de especies que tú. ¿Ha detectado la IA el nombre mal
# escrito? Si no da el mismo resultado, explica por qué.


# Respuesta: 
