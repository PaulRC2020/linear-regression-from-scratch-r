
source("../R/regression_utils.R")

datos <- data.frame(
  articulos = c(8,28,18,5,15),
  tiempo = c(6,7,3,2,4)
)

resultado <- regresion_lineal_simple(datos)

print(resultado)
graficas_residuos(datos[,1], datos[,2])
