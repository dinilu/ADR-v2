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

# Ejemplo de las diapositivas: un inventario forestal (datos simulados) en dos
# ficheros. Arboles.csv se guarda como un Excel en español, con "s/d" para los
# datos que faltan; Parcelas_inventario.csv es un CSV estándar. La columna de
# la parcela se llama distinto en cada fichero.
set.seed(2028)
n_parcelas <- 12
inventario <- data.frame(
  Plot = sprintf("P%02d", 1:n_parcelas),
  Orientacion = rep(c("Norte", "Sur"), each = n_parcelas / 2),
  Pendiente = round(runif(n_parcelas, 5, 35)),
  Altitud = round(runif(n_parcelas, 300, 900))
)
especies <- c("Quercus ilex", "Quercus suber", "Pinus pinea",
              "Pinus pinaster", "Olea europaea")
n_arboles <- 150
parcela <- sample(inventario$Plot, n_arboles, replace = TRUE)
sur <- inventario$Orientacion[match(parcela, inventario$Plot)] == "Sur"
diametro <- round(rlnorm(n_arboles, log(28), 0.35) * ifelse(sur, 0.8, 1), 1)
arboles <- data.frame(
  Parcela = parcela,
  Especie = sample(especies, n_arboles, replace = TRUE,
                   prob = c(0.35, 0.2, 0.2, 0.15, 0.1)),
  Diametro = diametro,
  Altura = round(2 + 0.25 * diametro + rnorm(n_arboles, 0, 1.5), 1),
  Estado = rbinom(n_arboles, 1, ifelse(sur, 0.18, 0.08))
)
arboles$Altura[sample(n_arboles, 9)] <- NA
arboles <- arboles[order(arboles$Parcela), ]
write.table(arboles, "data/Tema 4/Arboles.csv", sep = ";", dec = ",",
            na = "s/d", row.names = FALSE, quote = FALSE)
write.csv(inventario, "data/Tema 4/Parcelas_inventario.csv", row.names = FALSE)
