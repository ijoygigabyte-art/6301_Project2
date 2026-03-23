#Phase 2
# Module 1: Simple Linear Regression


if (!file.exists("ames_clean.rds")) {
    stop("Cleaned data not found. Please run dataExploration.R first.")
}

library(dplyr)
library(ggplot2)

ames_clean <- readRDS("ames_clean.rds")

# Fit Simple Linear Regression (SLR)
model.slr <- lm(Sale_Price ~ Gr_Liv_Area, data = ames_clean)

# Model Interpretation
print("Summary of Simple Linear Regression Model:")
summary_model <- summary(model.slr)
print(summary_model)

cat("\nSlope (Gr_Liv_Area):", coef(model.slr)["Gr_Liv_Area"])
cat("\nIntercept:", coef(model.slr)["(Intercept)"])
cat("\nR-squared:", summary_model$r.squared, "\n")

# Residual Diagnostics
p_res_fit <- ggplot(model.slr, aes(x = .fitted, y = .resid)) +
    geom_point(alpha = 0.5) +
    geom_hline(yintercept = 0, linetype = "dashed", color = "red") +
    geom_smooth(method = "loess", formula = y ~ x, color = "blue", se = FALSE) +
    theme_minimal() +
    labs(
        title = "Residuals vs Fitted (Simple Linear Regression)",
        x = "Fitted Values",
        y = "Residuals"
    )

p_qq <- ggplot(model.slr, aes(sample = .resid)) +
    stat_qq() +
    stat_qq_line(color = "red") +
    theme_minimal() +
    labs(title = "Normal Q-Q Plot")

print(p_res_fit)
print(p_qq)
