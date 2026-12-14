# credit-card-fraud-detection-r
Binary logistic regression model in R (dplyr, ggplot2, corrplot) for credit card fraud classification, evaluation, and diagnostic visualizations.
# Credit Card Fraud Detection in R

An exploratory and statistical modeling project in R that builds a binary logistic regression classifier (`glm` with a binomial link) to identify fraudulent transactions and visualizes model predictions, feature distributions, and predictor importance[cite: 27].

## Overview
- **Goal:** Classify transactions (`Class = 1` for fraud vs. `0` for normal) using `creditcard.csv` and evaluate model behavior through a confusion matrix and diagnostic plots[cite: 27].
- **Workflow:** Splits the dataset into a 70% training set and 30% test set (`set.seed(123)`), fits a logistic regression model (`Class ~ .`), generates class predictions at a `0.5` threshold, computes overall accuracy from the confusion matrix, and creates visual diagnostics[cite: 27].

## Tools & Libraries
- **Language:** R[cite: 27]
- **Libraries:** `dplyr`, `ggplot2`, `corrplot` (along with base R plotting functions)[cite: 27]

## Script Breakdown (`big data project.R`)
- **Exploration:** Inspects dataset structure (`str`), summary statistics (`summary`), and class counts (`table(data$Class)`)[cite: 27].
- **Train / Test Split:** Creates a 70/30 split (`train_data` and `test_data`) with `set.seed(123)` for reproducibility[cite: 27].
- **Modeling & Evaluation:** Trains `glm(Class ~ ., data = train_data, family = "binomial")`, predicts probabilities on `test_data`, compares against `0.5`, builds a confusion matrix, and prints overall accuracy[cite: 27].
- **Visualizations:**
  - Fraud prediction probability plot across the first 100 test predictions[cite: 27].
  - Logistic regression sigmoid S-curve on a sampled subset[cite: 27].
  - Scatter plot of `V1` vs. `V2` highlighting normal vs. fraud points[cite: 27].
  - Correlation heatmap (`corrplot`) across the first 10 variables[cite: 27].
  - Bar chart of the top 10 predictors ranked by absolute z-value (`z value`)[cite: 27].

## How to Run
1. Place `creditcard.csv` in your R working directory[cite: 27].
2. Install and load `dplyr`, `ggplot2`, and `corrplot`[cite: 27].
3. Run `big data project.R`[cite: 27].

## Notes & Future Improvements
- Fraud datasets are typically heavily imbalanced, so overall accuracy should be paired with fraud-focused metrics like precision, recall, F1-score, or ROC-AUC, and threshold tuning.
- You can also benchmark logistic regression against tree-based or ensemble models and compare feature importance across methods.
