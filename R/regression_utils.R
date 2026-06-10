
# Linear Regression Utilities in R
# Educational implementation using base R
# Author: Paul Ramirez

regresion_lineal_simple <- function(datos, x_nueva=NULL) {
  x <- datos[,1]
  y <- datos[,2]
  n <- nrow(datos)

  Sxx <- sum(x^2) - (sum(x)^2)/n
  Sxy <- sum(x*y) - (sum(x)*sum(y))/n
  Syy <- sum(y^2) - (sum(y)^2)/n

  beta1 <- Sxy/Sxx
  beta0 <- mean(y) - beta1*mean(x)

  r <- Sxy/sqrt(Sxx*Syy)
  r2 <- r^2

  y_hat <- beta0 + beta1*x
  residuos <- y - y_hat
  residuos_std <- (residuos - mean(residuos))/sd(residuos)

  if (!is.null(x_nueva)) {
    y_nueva <- beta0 + beta1*x_nueva
  } else {
    y_nueva <- NULL
  }

  list(
    beta0 = beta0,
    beta1 = beta1,
    r = r,
    r2 = r2,
    residuos = residuos,
    residuos_std = residuos_std,
    y_nueva = y_nueva
  )
}

graficas_residuos <- function(x, y) {
  modelo <- regresion_lineal_simple(data.frame(x=x,y=y))

  par(mfrow=c(2,2))

  plot(x, modelo$residuos_std,
       main="Standardized Residuals vs X",
       xlab="X", ylab="Standardized Residuals")
  abline(h=0)

  hist(modelo$residuos_std,
       main="Residual Histogram",
       xlab="Standardized Residuals")

  qqnorm(modelo$residuos_std)
  qqline(modelo$residuos_std)

  plot(modelo$residuos_std, type="b",
       main="Residual Sequence Plot",
       ylab="Standardized Residuals")
  abline(h=0)

  par(mfrow=c(1,1))
}
