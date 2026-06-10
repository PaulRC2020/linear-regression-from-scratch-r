
# Linear Regression From Scratch in R

Educational implementation of simple linear regression, correlation, coefficient of determination, residual analysis, confidence intervals, and prediction intervals using base R.

## Features

- Simple Linear Regression from first principles
- Correlation coefficient (r)
- Coefficient of determination (R²)
- Standardized residuals
- Residual diagnostics
- Confidence intervals for predictions
- Prediction intervals

## Quick start

```r
source("R/regression_utils.R")

datos <- data.frame(
  x = c(8, 28, 18, 5, 15),
  y = c(6, 7, 3, 2, 4)
)

resultado <- regresion_lineal_simple(datos)
# Print all results
print(resultado)
# Print determination coefficient
print(resultado$r2)
# Show residual graphs
graficas_residuos(datos[,1], datos[,2])
```
