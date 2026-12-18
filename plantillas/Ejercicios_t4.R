################################################################################
# Análisis de datos con R - Máster en Gestión Ambiental y Biodiversidad (UCO)
# Ejercicios de clase del tema 4: Del fichero al resultado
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



# Parte 1 - Importar y comprobar -----------------------------------------------

# Ejercicio 1
# Abre Parcelas_suelo.csv con el Bloc de notas o desde RStudio (File > Open
# File) y mira las primeras líneas. ¿Qué carácter separa las columnas? ¿Cómo
# se escriben los decimales? ¿Cómo están marcados los datos que faltan?


# Respuesta: 



# Ejercicio 2
# Lee Parcelas_suelo.csv con read.csv() sin ningún argumento más y comprueba
# el resultado con str(). ¿Qué ha pasado? Después, léelo de nuevo con los
# argumentos sep, dec y na.strings adecuados y guárdalo en un objeto llamado
# suelo. Comprueba con str() que pH y C_N son ahora numéricas.


# Respuesta: 



# Ejercicio 3
# Lee Parcelas_clima.csv y guárdalo en un objeto llamado clima. Para las dos
# tablas, comprueba el número de filas y columnas, cuántos NA hay en cada
# columna y si los mínimos y máximos de las variables tienen sentido
# (consulta el diccionario de datos).
# ¿Tienen las dos tablas el mismo número de parcelas? ¿Qué columnas tienen
# más datos ausentes?


# Respuesta: 




# Parte 2 - Limpiar ------------------------------------------------------------

# Ejercicio 1
# Crea en clima una columna Acer que sea un factor con los niveles "Ausente"
# y "Presente" a partir de la columna Acer.campestre (0 y 1). Comprueba con
# table() cuántas parcelas hay de cada tipo.


# Respuesta: 



# Ejercicio 2
# La columna con el código de la parcela se llama Plot en clima y Parcela en
# suelo. Cambia el nombre en suelo para que se llame Plot y comprueba el
# resultado con names().


# Respuesta: 



# Ejercicio 3
# Lee el fichero Abundance.csv del tema 1 y usa separate() del paquete tidyr
# para dividir la columna Species en dos columnas nuevas, Genus (género) y
# Epithet (epíteto específico). Usa el argumento remove = FALSE para
# conservar también la columna original. Después, usa table() y sort() para
# saber qué género tiene más especies.


# Respuesta: 



# Ejercicio 4 (Ampliación)
# ¿Cuántas parcelas de suelo tienen dato de pH? ¿Y de pH y C:N a la vez? Usa
# complete.cases().


# Respuesta: 




# Parte 3 - Combinar y analizar ------------------------------------------------

# Ejercicio 1
# Une clima y suelo en una sola tabla llamada parcelas con merge(), usando
# la columna Plot. Comprueba con nrow() que no has perdido parcelas.


# Respuesta: 



# Ejercicio 2
# Con la tabla combinada, responde a esta pregunta: ¿es distinto el C:N del
# suelo (C_N) en las parcelas con y sin Acer campestre? Calcula la mediana
# de cada grupo, dibuja un diagrama de cajas con los ejes en castellano y
# elige y aplica el test adecuado.
# Interpreta el resultado con la plantilla de interpretación: resultado,
# sentido y magnitud de la diferencia y conclusión.


# Respuesta: 




# Parte 4 - Leer código de la IA -----------------------------------------------

# Ejercicio 1
# Una IA ha propuesto este código para resumir los datos de la parte 3.
# Cópialo en tu script, ejecútalo y escribe encima de cada línea un
# comentario que explique qué hace.


# Respuesta: 



# Ejercicio 2
# Comprueba que el resultado coincide con el que obtienes en R base con
# table() y tapply() sobre las filas con dato de C_N. Si no coincide,
# explica por qué.


# Respuesta: 



# Ejercicio 3 (Ampliación)
# Dibuja con ggplot() y geom_boxplot() el mismo diagrama de cajas de la
# parte 3, con los títulos de los ejes en castellano usando labs().


# Respuesta: 
