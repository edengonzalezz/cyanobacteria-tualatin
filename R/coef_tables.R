# Function to create coefficient tables for blog post 

# Create table that contains: estimates of the coefficients, 95% CI bounds, and p_values

coef_table <- function(model) {
  knitr::kable(round(cbind(Estimate = coef(model), confint(model), 
    `p-value` = summary(model)$coefficients[, 4]),
    4))
}


# Convert all coefficients, except the intercept, into:
# percent change, with 95% CI and p-values
percent_table <- function(model) {
  pct <- 100 * (exp(cbind(coef(model), confint(model))) - 1)
  out <- cbind(pct, summary(model)$coefficients[, 4])
  colnames(out) <- c("% change", "2.5%", "97.5%", "p-values")
  knitr::kable(round(out[-1, ], 3))
}