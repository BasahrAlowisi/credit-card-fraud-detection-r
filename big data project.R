
# --- DATA INITIALIZATION ---
data <- read.csv("creditcard.csv") 

#--- library ---
library(dplyr)
library(ggplot2)
library(corrplot)
# --- DATA EXPLORATION ---
str(data)
summary(data)
table(data$Class)

# --- DATA SPLITTING (70/30) ---
set.seed(123)
index <- sample(1:nrow(data), 0.7 * nrow(data))
train_data <- data[index, ]
test_data <- data[-index, ]

# --- MODEL TRAINING ---
model <- glm(Class ~ ., data = train_data, family = "binomial")

# --- PREDICTIONS & EVALUATION ---
predictions <- predict(model, test_data, type = "response")
predicted_class <- ifelse(predictions > 0.5, TRUE, FALSE)
actual_class <- ifelse(test_data$Class == 1, TRUE, FALSE)
conf_matrix <- table(Actual = actual_class, Predicted = predicted_class)
print(conf_matrix)

# --- CALCULATE ACCURACY ---
# Using the confusion matrix
accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
print(paste("Accuracy:", round(accuracy * 100, 2), "%"))


# --- VISUALIZATION: PROBABILITY DISTRIBUTION ---
plot(predictions[1:100], main="Fraud Prediction Probabilities", col="red")

# --- VISUALIZATION: SIGMOID S-CURVE ---
test_sample <- test_data[test_data$Class == 1 | (test_data$Class == 0 & runif(nrow(test_data)) < 0.005), ]
sample_preds <- predict(model, test_sample, type = "response")

plot(sort(sample_preds), type="l", lwd=3, col="blue",
     main="Logistic Regression Sigmoid S-Curve (Sampled)",
     ylab="Probability of Fraud", xlab="Sampled Transactions")
abline(h=0.5, col="red", lty=2)

# --- VISUALIZATION: FEATURE DISTRIBUTION (V1 vs V2) ---
plot(test_data$V1, test_data$V2, col=ifelse(test_data$Class==1, "red", "black"),
     main="Data Distribution: V1 vs V2",
     pch=ifelse(test_data$Class==1, 19, 1))
legend("topright", legend=c("Normal", "Fraud"), col=c("black", "red"), pch=c(1, 19))

# --- VISUALIZATION: CORRELATION HEATMAP ---
cor_matrix <- cor(train_data[, 1:10])
corrplot(cor_matrix, method = "color", 
         main = "Variable Correlation Heatmap", 
         mar=c(0,0,2,0))

# --- VISUALIZATION: VARIABLE IMPORTANCE ---
importance <- abs(summary(model)$coefficients[, "z value"])
importance <- sort(importance, decreasing = TRUE)
barplot(importance[2:11], las = 2, col = "darkgreen", 
        main = "Top 10 Significant Features for Fraud Detection",
        ylab = "Z-score (Importance)")


