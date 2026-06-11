# Linear Regression Utilities in R
# Educational implementation using base R
# Author: Paul Ramirez | Beno Software
# ===============
#' Calculates a simple linear regression model
#'
#' This function calculates a simple regression model
#' from scratch, the values for r and r^2 and evaluates
#' the estimation of Y in a given new value for X.
#'
#' @param reg_data  Numeric. Matrix of nx2 values containing x and y vectors.
#' @param x_new     Numeric. Vector of new values of x in which to estimate new values of y
#' @return List.    List of results: regression coefficients, r and r^2, residuals and standardized residuals.
#' @examples
#' simple_linear_regression(c(10, 20, 30), c(1, 2, 3), x_new=15)
#' @export
simple_linear_regression <- function(reg_data, x_new=NULL) {
  # We assume X variable is located in first column of data
  # and Y variable, in second column
  # Extract observations in both variables and the number
  # of observations in file
  x <- reg_data[,1]
  y <- reg_data[,2]
  n <- nrow(reg_data)
  
  # Calculate the sums on X, Y and XY
  Sxx <- sum(x^2) - (sum(x)^2)/n
  Sxy <- sum(x*y) - (sum(x)*sum(y))/n
  Syy <- sum(y^2) - (sum(y)^2)/n
  
  # Calculate estimations for beta0 and beta1
  beta1 <- Sxy/Sxx
  beta0 <- mean(y) - beta1*mean(x)
  
  # Calculate correlation coefficient, r, and
  # determination coefficient, r^2
  r <- Sxy/sqrt(Sxx*Syy)
  r2 <- r^2
  
  # Calculate residuals and standardized residuals
  y_hat <- beta0 + beta1*x
  residuos <- y - y_hat
  residuos_std <- (residuos - mean(residuos))/sd(residuos)
  
  # Obtain the estimation for y_new if x_new is given
  if (!is.null(x_new)) {
    y_new <- beta0 + beta1*x_new
  } else {
    y_new <- NULL
  }
  
  # Create the list of results
  resultado = list(
    beta0 = beta0,
    beta1 = beta1,
    r = r,
    r2 = r2,
    residuos = residuos,
    residuos_std = residuos_std,
    y_new = y_new
  )
  
  # Return results
  return(resultado)
}
# ----------
#' Elaborates residuals plots for a simple linear
#' regression model
#'
#' This function elaborates residual plots for a simple
#' regression model 
#'
#' @param x Numeric. Vector de valores.
#' @param w Numeric. Vector de pesos, del mismo tamaño que `x`.
#' @return Numeric. La media ponderada.
#' @examples
#' weighted_mean(c(10, 20, 30), c(1, 2, 3))
#' @export
graficas_residuos <- function(x, y) {
  modelo <- simple_linear_regression(data.frame(x=x,y=y))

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
