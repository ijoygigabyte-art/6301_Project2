# Phase 3
# Bonus Module: Multiple Linear Regression (MLR) and Transformations


if (!require(AmesHousing)) install.packages("AmesHousing")
if (!require(dplyr)) install.packages("dplyr")
if (!require(ggplot2)) install.packages("ggplot2")
if (!require(MASS)) install.packages("MASS")
if (!require(gridExtra)) install.packages("gridExtra")

library(AmesHousing)
library(dplyr)
library(ggplot2)
library(MASS)
library(gridExtra)


ames_data <- make_ames()

ames_mlr_clean <- ames_data %>%
    filter(
        !is.na(Sale_Price), Sale_Price > 0,
        !is.na(Gr_Liv_Area), Gr_Liv_Area > 0,
        !is.na(Total_Bsmt_SF)
    ) %>%
    dplyr::select(Sale_Price, Gr_Liv_Area, Total_Bsmt_SF)

# MLR Model
model.mlr <- lm(Sale_Price ~ Gr_Liv_Area + Total_Bsmt_SF, data = ames_mlr_clean)

cat("--- MLR Model Summary (model.mlr) ---\n")
print(summary(model.mlr))

# Box-Cox Transformation

if (interactive()) {
    bc_mlr <- boxcox(model.mlr, lambda = seq(-2, 2, by = 0.1), plotit = TRUE)
    title("Box-Cox Transformation (Bonus Module)")
} else {
    bc_mlr <- boxcox(model.mlr, lambda = seq(-2, 2, by = 0.1), plotit = FALSE)
}

optimal_lambda_mlr <- bc_mlr$x[which.max(bc_mlr$y)]
lambda_ci_mlr <- bc_mlr$x[bc_mlr$y > max(bc_mlr$y) - qchisq(0.95, 1) / 2]

cat("Optimal Lambda for MLR: ", optimal_lambda_mlr, "\n")
cat("95% CI for Lambda:", range(lambda_ci_mlr), "\n")


# Fit Transformed Model
model.mlr.trans <- lm(log(Sale_Price) ~ Gr_Liv_Area + Total_Bsmt_SF, data = ames_mlr_clean)

cat("\n--- Transformed MLR Model Summary (model.mlr.trans) ---\n")
print(summary(model.mlr.trans))

# Diagnostics
get_diagnostic_plots <- function(model_obj, model_name) {
    p_res <- ggplot(model_obj, aes(x = .fitted, y = .resid)) +
        geom_point(alpha = 0.4, color = "darkgray") +
        geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
        geom_smooth(method = "loess", se = FALSE, color = "blue", formula = y ~ x) +
        theme_minimal() +
        labs(title = paste(model_name, "- Residuals"), x = "Fitted", y = "Residuals")

    p_qq <- ggplot(model_obj, aes(sample = .resid)) +
        stat_qq(alpha = 0.4, color = "darkgray") +
        stat_qq_line(color = "red") +
        theme_minimal() +
        labs(title = paste(model_name, "- Q-Q Plot"))

    return(list(res = p_res, qq = p_qq))
}

plots_mlr <- get_diagnostic_plots(model.mlr, "model.mlr (Base)")
plots_mlr_trans <- get_diagnostic_plots(model.mlr.trans, "model.mlr.trans (Log)")

if (interactive()) {
    grid.arrange(
        plots_mlr$res, plots_mlr$qq,
        plots_mlr_trans$res, plots_mlr_trans$qq,
        ncol = 2, nrow = 2
    )
}
