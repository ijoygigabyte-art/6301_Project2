#Phase 2
# Module 3: Weighted Least Squares (WLS)


library(dplyr)
library(ggplot2)
if (!require(gridExtra)) install.packages("gridExtra")
library(gridExtra)

if (!file.exists("ames_clean.rds")) {
    stop("Cleaned data not found. Please run dataExploration.R first.")
}
ames_clean <- readRDS("ames_clean.rds")

# 1. Fit Ordinary Least Squares (OLS) Model

model.ols <- lm(Sale_Price ~ Gr_Liv_Area, data = ames_clean)

cat("--- Ordinary Least Squares (OLS) Model Summary ---\n")
print(summary(model.ols))


# 2. Fit Weighted Least Squares (WLS) Model

ols_residuals <- residuals(model.ols)
wls_weights <- 1 / (ols_residuals^2)

model.wls <- lm(Sale_Price ~ Gr_Liv_Area,
    data = ames_clean,
    weights = wls_weights
)

cat("\n--- Weighted Least Squares (WLS) Model Summary ---\n")
print(summary(model.wls))

# 3. Model Comparison (Diagnostics)

cat("\n--- Comparing Residual Spread (OLS vs WLS) on plots ---\n")

get_diagnostic_plots <- function(model_obj, model_name, is_wls = FALSE) {
    if (is_wls) {
        res <- residuals(model_obj, type = "pearson")
    } else {
        res <- residuals(model_obj)
    }
    fit <- fitted(model_obj)

    plot_data <- data.frame(Fitted = fit, Residuals = res)

    p_res <- ggplot(plot_data, aes(x = Fitted, y = Residuals)) +
        geom_point(alpha = 0.4, color = "darkgray") +
        geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
        geom_smooth(method = "loess", se = FALSE, color = "blue", formula = y ~ x) +
        theme_minimal() +
        labs(
            title = paste(model_name, "- Residuals"),
            subtitle = ifelse(is_wls, "(Weighted Residuals)", "(Standard Residuals)"),
            x = "Fitted Values",
            y = "Residuals"
        )

    return(p_res)
}

plot_ols <- get_diagnostic_plots(model.ols, "OLS Model", is_wls = FALSE)
plot_wls <- get_diagnostic_plots(model.wls, "WLS Model", is_wls = TRUE)

if (interactive()) {
    grid.arrange(plot_ols, plot_wls, ncol = 2)
}


