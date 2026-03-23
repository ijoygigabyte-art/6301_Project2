# Project Roadmap & Requirements Document

## Project Overview
This project involves a three-module statistical analysis using the **AMES Housing Dataset**. The primary goal is to apply various regression techniques, ranging from simple linear regression to advanced transformations and weighted least squares, to appropriately model housing prices.

---

## Roadmap

### Phase 1: Data Preparation & Setup 
- [ ] Load the AMES Housing dataset.
- [ ] Perform exploratory data analysis (EDA) to understand distributions and missing values.
- [ ] Clean and preprocess the data (especilly the variables needed for the modules: `Sale_Price`, `Gr_Liv_Area`, `Total_Bsmt_SF`, etc.).

### Phase 2: Core Modules Implementation
- [ ] **Module 1**: Implement Simple Linear Regression (SLR) and interpret the model.Use residual plot diagnostics to check for violations of linear regression assumptions.
- [ ] **Module 2**: Apply Data Transformations (Inverse, Box-Cox).
- [ ] **Module 3**: Implement Weighted Least Squares (WLS) regression using lm() and weights.

### Phase 3: Bonus Section Analysis
- [ ] Fit the initial Multiple Linear Regression (MLR) model.
- [ ] Perform Box-Cox transformation on the response variable.
- [ ] Fit the new transformed MLR model.
- [ ] Conduct comparative analysis and model diagnostics.

### Phase 4: Final Review & Reporting
- [ ] Compile the final code (likely R script/Rmd).
- [ ] Write the final report/interpretations for all modules and the bonus questions.

---

## Detailed Requirements

### Module 1: Simple Linear Regression
- **Objective:** Perform a simple linear regression using the AMES Housing dataset.
- **Tasks:**
  - Select one independent predictor variable (Gr_Liv_Area) to model a response (`Sale_Price`).
  - Fit the SLR model.
  - Interpret the slope, intercept, and $R^2$ values.
  - Assess basic residual diagnostics for violations of linear regression assumptions.

### Module 2: Transformations
- **Objective:** Utilize transformations to correct violations of linear regression assumptions (e.g., non-linearity, non-constant variance).
- **Tasks:**
  - **Inverse Transformation:** Apply an inverse response plot ($1/y$) and evaluate which transformation is better. Mention limitations of the transformation.
  - **Box-Cox Transformation:** Use the Box-Cox method to identify the optimal lambda ($\lambda$) for transformation.
  - Compare the transformed models to the original un-transformed models.

### Module 3: Weighted Least Squares (WLS)
- **Objective:** Address heteroscedasticity (non-constant variance) in the residuals.
- **Tasks:**
  - Identify a model setup that exhibits heteroscedasticity.
  - Define appropriate weights (e.g., inversely proportional to the variance of the residuals).
  - Fit the WLS model and compare its residual spread to the Ordinary Least Squares (OLS) model (coefficients, standard errors, Residual plot, R-squared, etc.)

---

## Bonus Section Requirements

**Dataset:** AMES Housing Dataset

- **Part (a): Initial MLR Model**
  - **Action:** Fit a multiple linear regression model predicting `Sale_Price` using the predictors `Gr_Liv_Area` and `Total_Bsmt_SF`.
  - **Naming Convention:** Call this model `model.mlr`.

- **Part (b): Box-Cox Transformation**
  - **Action:** Use the Box-Cox procedure to find a suitable transformation for the response variable, `Sale_Price`.
  - **Requirement:** Explain the transformation that is implied by the estimated $\lambda$ (e.g., if $\lambda \approx 0$, it implies a log transformation; if $\lambda \approx 0.5$, a square root).

- **Part (c): Transformed MLR Model**
  - **Action:** Fit a new multiple linear regression model using the newly transformed response variable from Part (b).
  - **Naming Convention:** Call this model `model.mlr.trans`.

- **Part (d): Model Comparison**
  - **Action:** Compare `model.mlr` and `model.mlr.trans`.
  - **Metrics for Comparison:** 
    - Residual plots (Residuals vs. Fitted values).
    - Normality of residuals (Q-Q plots, histograms, or formal tests like Shapiro-Wilk).
  - **Analysis:** Determine whether the standard regression assumptions (linearity, homoscedasticity, normality) have improved.
  - **Conclusion:** Briefly state which of the two models you prefer and justify your reasoning.
