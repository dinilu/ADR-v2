################################################################################
# Análisis de datos con R - Máster en Gestión Ambiental y Biodiversidad (UCO)
# Ejercicios de clase del tema 1: Introducción a R
#
# Nombre y apellidos: 
# Fecha:              
#
# Uso de IA: (borra la opción que no corresponda)
#   - No he usado IA en este script.
#   - He usado IA en los bloques marcados con "# IA:" (indico qué le pedí).
################################################################################

# Los ejercicios marcados como (Ampliación) son opcionales.
# Las líneas del enunciado que empiezan por "#   " son código de ejemplo:
# cópialas debajo sin la # para ejecutarlas.


# Parte 1 - Trabajando con vectores --------------------------------------------

# Ejercicio 1
# Como muchas funciones en R, seq() es flexible y puede trabajar de formas
# muy diferentes. Merece la pena entender cómo y porqué funciona de la forma
# en la que lo hace. Prueba los siguientes comandos y explica debajo de cada
# uno de ellos cual es el resultado y porqué crees que devuelve dicho
# resultado:
#   seq()
#   seq(0, 5)
#   seq(from = 0, to = 5)
#   seq(to = 5)
#   seq(to = 5, by = 0.5)
#   seq(from = 10, to = 1, length.out = 10)
#   seq(from = 5, to = 1, by = -2)
#   seq(from = 5, to = 1, by = 2)


# Respuesta: 



# Ejercicio 2
# Fijaros que se pueden pasar argumentos a una función en R ya sea por su
# nombre (por ejemplo, to = 5 o by = 0.1), o simplemente colocando los
# parámetros en el orden correcto. La función seq() espera que le des
# argumentos en el orden (from, to, by). Puedes averiguarlo revisando el
# archivo de ayuda ejecutando el código ?seq o help(). En caso de duda, es
# más seguro especificar argumentos por su nombre, en cuyo caso cualquier
# orden está bien. Puedes probar por ejemplo con los siguientes comandos:
#   seq(4, 8, 1)
#   seq(by = 1, to = 8, from = 4)
#   seq(to = 8, by = 1, from = 4)
# Contesta a la siguiente pregunta ¿Se interpretan y devuelven el mismo
# resultado todos estos comandos?


# Respuesta: 



# Ejercicio 3 (Ampliación)
# Si se está interesado en generar una secuencia entera, a menudo es más
# rápido usar un operador (un símbolo reservado para una tarea especial).
# Aquí, podríamos generar la secuencia anterior usando el operador :.
#   4:8
# Otros operadores comunes son +, -, *, /, ^, entre otros. Prueba todos
# ellos y explica debajo de cada línea que hace dicho operador.


# Respuesta: 



# Ejercicio 4
# Usa seq() y c() para crear un vector llamado a que contenga los números
# enteros del 1 al 10, seguido de los números enteros pares del 20 al 30,
# seguidos de los múltiplos de 5 del 150 al 100 (cuenta regresiva). Contesta
# las siguientes preguntas: ¿Cuál es la longitud del vector a? ¿Cuál es el
# decimocuarto elemento del vector "a"?


# Respuesta: 



# Ejercicio 5
# Ahora genera en una sola línea de código un vector con los valores de a en
# las posiciones 2º, 23º y 10º, en ese mismo orden.


# Respuesta: 



# Ejercicio 6
# Crea cuatro vectores diferentes. El primero llamado "nombres" con los
# nombres de 15 personas ficticias. El segundo llamado "país" con el país de
# nacimiento de esas mismas 15 personas ficticias. Asegúrate que el vector
# país tiene los datos de forma categórica o factor. El tercero llamado
# "peso" con el peso en kilogramos de cada una de esas 15 personas.
# Finalmente, el cuarto vector llamado "altura" deberá tener la estatura en
# metros de cada uno de ellos. Tened en cuenta, que los 4 vectores se
# ordenarán de forma correlativa: El primer peso que especifiquéis en el
# vector "peso" corresponderá al peso de la persona cuyo nombre aparezca en
# primera posición en el vector "nombres". Una vez que hayas creado los
# cuatro vectores, calcula el índice de masa corporal (IMC), usando la
# siguiente fórmula: IMC = peso / estatura^2. Con esta información crear un
# vector con los nombres de las personas que hayan obtenido un IMC superior
# a 25.


# Respuesta: 



# Ejercicio 7 (Ampliación)
# Consulta la ayuda de la función data.frame() y explica que crees que hace
# la función, cuáles son los argumentos que acepta, en que orden debo
# especificarlos si no los nombro, y cuál es el valor por defecto de esos
# argumentos. Finalmente, genera un código de ejemplo donde uses la función
# correctamente.


# Respuesta: 




# Parte 2 - Trabajando con matrices y data.frames ------------------------------

# Ejercicio 1
# Crea una matriz llamada "A" que tenga 12 filas y 8 columnas, donde cada
# elemento en la matriz sea un número diferente generado aleatoriamente de
# una distribución normal con una media de 3 y una desviación estándar de 2.
# Establece una nueva variable "b" que sea igual al elemento en la quinta
# fila y la sexta columna de "A".
# Ten en cuenta que, una vez que se establece, b es independiente de A.
# Mantendrá su valor como esté definido, incluso si los elementos de A
# cambian posteriormente.


# Respuesta: 



# Ejercicio 2
# Crea un data frame llamado "datos" que contenga la información de los
# cuatro vectores (i.e., nombres, país, peso y altura) de los ejercicios
# anteriores. Vuelve a calcular el IMC, pero usando los datos almacenados
# dentro de este data frame e incorpora el resultado como una nueva columna
# dentro del propio data frame.


# Respuesta: 




# Parte 3 - Usando ficheros de datos -------------------------------------------

# Ejercicio 1
# Lee en R un fichero de datos de ejemplo ("Abundance.csv", dentro de la
# carpeta Tema 1 de los datos) que incluye información sobre la abundancia
# de varias especies en diferentes sitios y llama al data frame resultante
# "abundancia". Usa head(), names() y str() para explorar la estructura del
# data frame "abundancia". Contesta las siguientes preguntas ¿Cuáles son los
# nombres de las especies muestreadas? ¿Cuantos sitios se han muestreado?


# Respuesta: 



# Ejercicio 2
# Usa la función apply() para calcular la abundancia promedio de cada
# especie.
# Ten en cuenta que ahora estamos trabajando con un data frame, por lo que
# no todas las columnas son numéricas. La columna con el nombre de especie
# no puede realizar operaciones numéricas, por lo que tendrás que excluir
# esa columna de alguna manera. Para ello puedes usar los corchetes [] de
# forma similar a como hacíamos para seleccionar elementos dentro de un
# vector o de una matriz.


# Respuesta: 



# Ejercicio 3 (Ampliación)
# Usa la función apply() para calcular la abundancia promedio en cada sitio.


# Respuesta: 



# Ejercicio 4
# Usa la función which() para determinar qué sitios tienen al menos 10
# individuos de Lupinus bicolor. Usa la función which() para determinar qué
# especies tienen una abundancia de al menos 5 en el Site5.


# Respuesta: 



# Ejercicio 6
# Usando la matriz "presencia" que creaste y la función apply(), calcula la
# riqueza de especies (i.e. el número de especies) de cada sitio.


# Respuesta: 



# Ejercicio 7 (Ampliación)
# Usando la matriz "presencia" que creaste y la función apply(), calcula la
# prevalencia de cada especie (i.e. el número de veces que ocurre con
# respecto al número total de sitios).


# Respuesta: 



# Ejercicio 8
# Escribe la matriz "presencia" que creaste en un archivo "Presence.csv".
# Usa exactamente ese nombre: lo necesitarás en el homework de este tema.


# Respuesta: 
