# Crea los ficheros del tema 4 a partir de "data/Tema 3/Maple data.csv"
# (ejecutar desde la raíz del proyecto). Son las mismas parcelas, separadas
# en dos ficheros: el de suelo se guarda como lo haría un Excel en español
# (";" entre columnas, coma decimal, "-" para los datos que faltan) y con las
# filas en otro orden, para practicar la importación y la unión de tablas.
maple <- read.csv("data/Tema 3/Maple data.csv")

clima <- maple[, c("Plot", "X", "Y", "Elevation", "Temp_annual", "Temp_jan",
                   "Temp_july", "Precipitation", "Acer.campestre")]
write.csv(clima, "data/Tema 4/Parcelas_clima.csv", row.names = FALSE)

set.seed(2027)
suelo <- maple[sample(nrow(maple)), c("Plot", "pH", "C_N")]
names(suelo) <- c("Parcela", "pH", "C_N")
write.table(suelo, "data/Tema 4/Parcelas_suelo.csv", sep = ";", dec = ",",
            na = "-", row.names = FALSE, quote = FALSE)
