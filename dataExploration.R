# Phase 1: Data Preparation & Setup


packages <- c("AmesHousing", "dplyr", "ggplot2", "tidyr", "corrplot")
new_packages <- packages[!(packages %in% installed.packages()[, "Package"])]
if (length(new_packages)) install.packages(new_packages)

library(AmesHousing)
library(dplyr)
library(ggplot2)
library(tidyr)
library(corrplot)

# 1. Load Data
ames_data <- make_ames()
key_vars <- c("Sale_Price", "Gr_Liv_Area")

# 2. Clean Data (Filter before EDA)
# Identifying counts for debugging/validation
n_na <- colSums(is.na(ames_data[key_vars]))
n_zero <- colSums(ames_data[key_vars] == 0, na.rm = TRUE)
n_nonpositive <- colSums(ames_data[key_vars] <= 0, na.rm = TRUE)

print("Check counts (NA, Zero, Non-positive):")
print(rbind(n_na, n_zero, n_nonpositive))

ames_clean <- ames_data %>%
    filter(
        !is.na(Sale_Price), Sale_Price > 0,
        !is.na(Gr_Liv_Area), Gr_Liv_Area > 0
    ) %>%
  dplyr::select(all_of(key_vars), everything())

print("Data cleaning complete. Dimensions of cleaned data:")
print(dim(ames_clean))
print(head(ames_clean))

# 3. Exploratory Data Analysis (EDA) on Cleaned Data
p1 <- ggplot(ames_clean, aes(x = Sale_Price)) +
    geom_histogram(bins = 50, fill = "dodgerblue", color = "black", alpha = 0.7) +
    theme_minimal() +
    labs(title = "Distribution of Sale Price (Cleaned)", x = "Sale Price ($)", y = "Count")

p2 <- ggplot(ames_clean, aes(x = Gr_Liv_Area)) +
    geom_histogram(bins = 50, fill = "forestgreen", color = "black", alpha = 0.7) +
    theme_minimal() +
    labs(title = "Distribution of Living Area (Cleaned)", x = "Living Area (sq ft)", y = "Count")

# Correlation Matrix on Cleaned Data
numeric_vars <- ames_clean %>% dplyr::select(where(is.numeric))
cor_matrix <- cor(numeric_vars %>% dplyr::select(all_of(key_vars)), use = "complete.obs")

print("Correlation Matrix (Cleaned Data):")
print(cor_matrix)

if (interactive()) {
    print(p1)
    print(p2)
    corrplot(cor_matrix,
        method = "number", type = "full",
        tl.col = "black", tl.srt = 45,
        title = "Correlation (Cleaned Data)", mar = c(0, 0, 1, 0)
    )
}

# 4. Save Final Dataset
saveRDS(ames_clean, "ames_clean.rds")

