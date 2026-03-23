#Phase 2
# Module 2: Transformations


if (!require(MASS)) install.packages("MASS")
if (!require(gridExtra)) install.packages("gridExtra")
library(gridExtra)
library(MASS)
library(dplyr)
library(ggplot2)
library(car)

if (!file.exists("ames_clean.rds")) {
    stop("Cleaned data not found. Please run dataExploration.R first.")
}
ames_clean <- readRDS("ames_clean.rds")

model.slr <- lm(Sale_Price ~ Gr_Liv_Area, data = ames_clean)
inverseResponsePlot(model.slr, lambda = c(-1, 0, 0.5, 1))

bc <- boxcox(model.slr, lambda = seq(-2, 2, by = 0.1))
optimal_lambda <- bc$x[which.max(bc$y)]
cat("\nOptimal Lambda: ", optimal_lambda, "\n")
lambda_ci <- bc$x[bc$y > max(bc$y) - qchisq(0.95, 1) / 2]
cat("  95% CI for Lambda:", range(lambda_ci), "\n")

model.log <- lm(log(Sale_Price) ~ Gr_Liv_Area, data = ames_clean)

cat("\n--- Log Transformed Model Summary ---\n")
print(summary(model.log))


# Diagnostic Comparison (Original vs Log)

get_diagnostic_plots <- function(model_obj, model_name) {
    p_res <- ggplot(model_obj, aes(x = .fitted, y = .resid)) +
        geom_point(alpha = 0.4, color = "darkgray") +
        geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
        geom_smooth(method = "loess", se = FALSE, color = "blue", formula = y ~ x) +
        theme_minimal() +
        labs(title = paste(model_name, "- Residuals vs Fitted"), x = "Fitted Values", y = "Residuals")

    p_qq <- ggplot(model_obj, aes(sample = .resid)) +
        stat_qq(alpha = 0.4, color = "darkgray") +
        stat_qq_line(color = "red") +
        theme_minimal() +
        labs(title = paste(model_name, "- Q-Q Plot"))

    return(list(res = p_res, qq = p_qq))
}

plots_original <- get_diagnostic_plots(model.slr, "Original SLR")
plots_log <- get_diagnostic_plots(model.log, "Log Transformed")

if (interactive()) {
    grid.arrange(
        plots_original$res, plots_original$qq,
        plots_log$res, plots_log$qq,
        ncol = 2, nrow = 2
    )
}
