# =====================================================
# DISEASE RESISTANCE PREDICTION IN DAIRY CATTLE
# Logistic Regression Analysis
# =====================================================

# =====================================================
# IMPORT DATA
# =====================================================

# Import dataset from CSV file
dataset <- read.csv(file.choose())

# =====================================================
# DATA INSPECTION
# =====================================================

# Display number of observations and variables
dim(dataset)

# Display variable names
names(dataset)

# Display first six observations
head(dataset)

# Generate descriptive statistics
summary(dataset)

# =====================================================
# DATA PREPARATION
# =====================================================

# Convert categorical variables to factors
# This ensures that logistic regression treats them as
# categorical rather than continuous variables

dataset$Breed <- as.factor(dataset$Breed)

dataset$Sex <- as.factor(dataset$Sex)

dataset$Vaccination_Status <- as.factor(dataset$Vaccination_Status)

dataset$Mastitis_Status <- as.factor(dataset$Mastitis_Status)

dataset$Disease_Status <- as.factor(dataset$Disease_Status)

# Confirm successful conversion
summary(dataset)

# =====================================================
# EXPLORATORY DATA ANALYSIS (EDA)
# =====================================================

# Frequency distribution of disease resistance status
table(dataset$Disease_Status)

# -----------------------------------------------------
# Disease Status by Breed
# -----------------------------------------------------

breed_disease <- table(dataset$Breed,
                       dataset$Disease_Status)

barplot(breed_disease,
        beside = TRUE,
        legend = TRUE,
        xlab = "Breed",
        ylab = "Number of Cattle",
        main = "Disease Status by Breed")

# -----------------------------------------------------
# Disease Status by Sex
# -----------------------------------------------------

sex_disease <- table(dataset$Sex,
                     dataset$Disease_Status)

barplot(sex_disease,
        beside = TRUE,
        legend = TRUE,
        xlab = "Sex",
        ylab = "Number of Cattle",
        main = "Disease Status by Sex")

# -----------------------------------------------------
# Age Distribution by Disease Status
# -----------------------------------------------------

boxplot(Age ~ Disease_Status,
        data = dataset,
        main = "Age Distribution by Disease Status",
        xlab = "Disease Status",
        ylab = "Age (Years)",
        col = c("skyblue", "gold"))

# -----------------------------------------------------
# Body Weight Distribution by Disease Status
# -----------------------------------------------------

boxplot(Body_Weight ~ Disease_Status,
        data = dataset,
        main = "Body Weight by Disease Status",
        xlab = "Disease Status",
        ylab = "Body Weight (kg)",
        col = c("lightcoral", "lightgreen"))

# =====================================================
# CORRELATION ANALYSIS
# =====================================================

# Scatter plot showing relationship between age and weight
plot(dataset$Age,
     dataset$Body_Weight,
     main = "Age versus Body Weight",
     xlab = "Age (Years)",
     ylab = "Body Weight (kg)")

# Add regression line
abline(lm(Body_Weight ~ Age,
          data = dataset),
       col = "blue",
       lwd = 3)

# Calculate Pearson correlation coefficient
cor(dataset$Age,
    dataset$Body_Weight)

# Interpretation:
# 0.20 - 0.39 = Weak to Moderate Positive Relationship
# 0.40 - 0.59 = Moderate Positive Relationship

# =====================================================
# LOGISTIC REGRESSION MODELS
# =====================================================

# -----------------------------------------------------
# MODEL 1: Age Only
# -----------------------------------------------------

model1 <- glm(Disease_Status ~ Age,
              data = dataset,
              family = binomial())

summary(model1)

# Odds Ratios
exp(coef(model1))
# Age (OR = 1.0291)
# Each additional year of age increases the odds of disease
# resistance by approximately 2.91%.

# Intercept (OR = 0.6949)
# The intercept represents the baseline odds of disease
# resistance when Age = 0 years. Since dairy cattle in this
# study range from 2 to 8 years of age, the intercept has
# little biological meaning and is not usually interpreted.

# Overall Conclusion:
# Age was positively associated with disease resistance.
# For every one-year increase in age, the odds of disease
# resistance increased by approximately 2.91%.
# However, age alone provides limited information because
# disease resistance is also influenced by immune status,
# vaccination history, breed and mastitis status.
# 95% Confidence Intervals
exp(confint(model1))

# -----------------------------------------------------
# MODEL 2: Basic Animal Characteristics
# -----------------------------------------------------

model2 <- glm(Disease_Status ~ Age +
                Sex +
                Body_Weight,
              data = dataset,
              family = binomial())

summary(model2)

exp(coef(model2))
# Age (OR = 1.0143)
# Each additional year of age increases the odds of disease
# resistance by approximately 1.43%.

# Sex (OR = 0.9486)
# Male cattle have approximately 5.14% lower odds of disease
# resistance compared with female cattle.

# Body_Weight (OR = 1.0007)
# Each additional kilogram of body weight increases the odds
# of disease resistance by approximately 0.07%.
# This effect is extremely small.

# Intercept (OR = 0.5073)
# The intercept represents the baseline odds of disease
# resistance when Age = 0, Body_Weight = 0, and Sex is the
# reference category (Female). This value is typically not
# biologically meaningful and is not usually interpreted.

# Overall Conclusion:
# Age showed a small positive association with disease
# resistance. Body weight also showed a very small positive
# association. Male cattle had slightly lower odds of disease
# resistance compared with females. Overall, the effects in
# this model were relatively small.

exp(confint(model2))

# -----------------------------------------------------
# MODEL 3: Full Health Model
# -----------------------------------------------------

model3 <- glm(Disease_Status ~ Age +
                Sex +
                White_Blood_Cell_Count +
                Antibody_Level +
                Vaccination_Status +
                Mastitis_Status,
              data = dataset,
              family = binomial())

summary(model3)

exp(coef(model3))
# Age (OR = 1.0135)
# Each additional year of age increases the odds of disease
# resistance by approximately 1.35%.

# Sex (OR = 0.9123)
# Male cattle have approximately 8.77% lower odds of disease
# resistance compared with female cattle.

# White_Blood_Cell_Count (OR = 1.1569)
# Each 1-unit increase in white blood cell count increases
# the odds of disease resistance by approximately 15.69%.

# Antibody_Level (OR = 1.0420)
# Each 1-unit increase in antibody level increases the odds
# of disease resistance by approximately 4.20%.

# Vaccination_Status (OR = 4.1814)
# Vaccinated cattle have approximately 4.18 times higher odds
# of disease resistance compared with unvaccinated cattle.
# This corresponds to about 318% higher odds.

# Mastitis_Status (OR = 0.2823)
# Cattle with mastitis have approximately 71.77% lower odds
# of disease resistance compared with cattle without mastitis.

# Overall Conclusion:
# Vaccination_Status showed the strongest positive association
# with disease resistance, while Mastitis_Status showed the
# strongest negative association. White blood cell count and
# antibody level were positively associated with disease
# resistance, whereas male sex was associated with slightly
# lower disease resistance.

exp(confint(model3))

# -----------------------------------------------------
# MODEL 4: Reduced Health Model
# -----------------------------------------------------

model4 <- glm(Disease_Status ~ Age +
                White_Blood_Cell_Count +
                Antibody_Level +
                Vaccination_Status +
                Mastitis_Status,
              data = dataset,
              family = binomial())

summary(model4)

exp(coef(model4))

# Age (OR = 1.0129)
# Each additional year of age increases the odds of disease
# resistance by approximately 1.29%.

# White_Blood_Cell_Count (OR = 1.1568)
# Each 1-unit increase in white blood cell count increases
# the odds of disease resistance by approximately 15.68%.

# Antibody_Level (OR = 1.0420)
# Each 1-unit increase in antibody level increases the odds
# of disease resistance by approximately 4.20%.

# Vaccination_Status (OR = 4.1759)
# Vaccinated cattle have approximately 4.18 times higher odds
# of disease resistance compared with unvaccinated cattle.
# This corresponds to approximately 317.59% higher odds.

# Mastitis_Status (OR = 0.2824)
# Cattle with mastitis have approximately 71.76% lower odds
# of disease resistance compared with cattle without mastitis.

# Overall Conclusion:
# Vaccination_Status showed the strongest positive association
# with disease resistance, increasing the odds by more than
# four times. White blood cell count and antibody level were
# also positively associated with disease resistance.
# Mastitis_Status showed the strongest negative association,
# reducing the odds of disease resistance by approximately 72%.
# Age had a small positive effect on disease resistance.

exp(confint(model4))

# -----------------------------------------------------
# FINAL MODEL: Breed + Health Variables
# -----------------------------------------------------

model_final <- glm(
  Disease_Status ~ Breed +
    Age +
    Body_Weight +
    White_Blood_Cell_Count +
    Antibody_Level +
    Vaccination_Status +
    Mastitis_Status,
  family = binomial,
  data = dataset
)

summary(model_final)

# Odds Ratios
exp(coef(model_final))

# Breed 2 (OR = 0.5284)
# Cattle from Breed 2 have approximately 47.16% lower odds
# of disease resistance compared with Breed 1 (reference breed).

# Breed 3 (OR = 0.7538)
# Cattle from Breed 3 have approximately 24.62% lower odds
# of disease resistance compared with Breed 1.

# Breed 4 (OR = 0.7259)
# Cattle from Breed 4 have approximately 27.41% lower odds
# of disease resistance compared with Breed 1.

# Breed 5 (OR = 0.9201)
# Cattle from Breed 5 have approximately 7.99% lower odds
# of disease resistance compared with Breed 1.

# Age (OR = 1.0605)
# Each additional year of age increases the odds of disease
# resistance by approximately 6.05%.

# Body_Weight (OR = 0.9978)
# Each additional kilogram of body weight decreases the odds
# of disease resistance by approximately 0.22%.
# The effect is very small.

# White_Blood_Cell_Count (OR = 1.1570)
# Each 1-unit increase in white blood cell count increases
# the odds of disease resistance by approximately 15.70%.

# Antibody_Level (OR = 1.0415)
# Each 1-unit increase in antibody level increases the odds
# of disease resistance by approximately 4.15%.

# Vaccination_Status (OR = 4.1879)
# Vaccinated cattle have approximately 4.19 times higher odds
# of disease resistance compared with unvaccinated cattle.
# This corresponds to approximately 318.79% higher odds.

# Mastitis_Status (OR = 0.2817)
# Cattle with mastitis have approximately 71.83% lower odds
# of disease resistance compared with cattle without mastitis.

# Overall Conclusion:
# Vaccination_Status showed the strongest positive association
# with disease resistance. White blood cell count, antibody
# level and age were also positively associated with disease
# resistance. Mastitis_Status showed the strongest negative
# association. Compared with Breed 1, all other breeds had
# lower odds of disease resistance, with Breed 2 showing the
# largest reduction.

# 95% Confidence Intervals
exp(confint(model_final))

# =====================================================
# MULTICOLLINEARITY ASSESSMENT
# =====================================================

library(car)

# VIF values less than 5 indicate acceptable
# multicollinearity levels

vif(model_final)
# =====================================================
# VARIANCE INFLATION FACTOR (VIF) INTERPRETATION
# =====================================================

# Breed
# Adjusted VIF = 1.30
# Indicates very low multicollinearity.

# Age
# Adjusted VIF = 1.43
# Indicates very low multicollinearity.

# Body_Weight
# Adjusted VIF = 3.07
# Indicates moderate correlation with other predictors,
# but remains below commonly accepted thresholds.

# White_Blood_Cell_Count
# Adjusted VIF = 1.00
# No evidence of multicollinearity.

# Antibody_Level
# Adjusted VIF = 1.01
# No evidence of multicollinearity.

# Vaccination_Status
# Adjusted VIF = 1.00
# No evidence of multicollinearity.

# Mastitis_Status
# Adjusted VIF = 1.01
# No evidence of multicollinearity.

# Overall Conclusion:
# All predictor variables have acceptable VIF values.
# The highest adjusted VIF was observed for Body_Weight
# (3.07), which is still below the commonly used threshold
# of 5. Therefore, multicollinearity is not considered a
# concern in the final logistic regression model.
# =====================================================
# MODEL COMPARISON
# =====================================================

# Lower AIC indicates better model performance

AIC(model1,
    model2,
    model3,
    model4,
    model_final)
# =====================================================
# AIC COMPARISON OF LOGISTIC REGRESSION MODELS
# =====================================================

# Model 1 (Age only)
# AIC = 4124.644
# Highest AIC among all models, indicating poor fit.

# Model 2 (Age + Sex + Body Weight)
# AIC = 4126.675
# Slightly higher than Model 1, suggesting that adding
# Sex and Body Weight did not improve model performance.

# Model 3 (Health-related variables)
# AIC = 3593.522
# Large reduction in AIC, indicating substantial improvement
# in model fit compared with Models 1 and 2.

# Model 4 (Refined health model)
# AIC = 3591.970
# Slightly lower AIC than Model 3, suggesting a better
# balance between model fit and complexity.

# Final Model (Breed + Health variables + Body Weight)
# AIC = 3590.913
# Lowest AIC among all models, indicating the best overall fit.

# Overall Conclusion:
# The final model had the lowest AIC value and was therefore
# selected as the preferred logistic regression model.
# Inclusion of Breed and Body Weight provided a small
# improvement in model performance beyond Model 4.

# =====================================================
# MODEL PREDICTION PERFORMANCE
# =====================================================

# Predict probabilities for all cattle
pred_dataset <- predict(model_final,
                        type = "response")

# Convert probabilities to YES/NO classifications
pred_dataset_class <- ifelse(pred_dataset > 0.5,
                             "YES",
                             "NO")

# Confusion Matrix
table(Predicted = pred_dataset_class,
      Actual = dataset$Disease_Status)

# Classification Accuracy
mean(pred_dataset_class ==
       dataset$Disease_Status)
# =====================================================
# MODEL ACCURACY
# =====================================================

# Accuracy = 67.87%

# The final logistic regression model correctly classified
# approximately 67.87% of cattle as disease resistant or
# non-disease resistant.

# This means that about 68 out of every 100 cattle were
# correctly predicted by the model.

# Overall Conclusion:
# The model demonstrated moderate predictive performance.
# Although prediction accuracy was above random chance,
# there is still room for improvement through the inclusion
# of additional predictors or the use of machine learning
# approaches such as Random Forest.

# Interpretation:
# < 60% = Poor
# 60–70% = Fair
# 70–80% = Good
# 80–90% = Very Good
# > 90% = Excellent

# =====================================================
# PREDICTION FOR A NEW ANIMAL
# =====================================================

new_cattle <- data.frame(
  Breed = factor(
    1,
    levels = levels(dataset$Breed)
  ),
  Age = 5,
  Body_Weight = 600,
  White_Blood_Cell_Count = 8.5,
  Antibody_Level = 80,
  Vaccination_Status = factor(
    1,
    levels = levels(dataset$Vaccination_Status)
  ),
  Mastitis_Status = factor(
    0,
    levels = levels(dataset$Mastitis_Status)
  )
)

# Predict probability of disease resistance
pred_prob <- predict(
  model_final,
  newdata = new_cattle,
  type = "response"
)

pred_prob

# =====================================================
# PREDICTION FOR NEW CATTLE
# =====================================================

# Predicted probability = 0.723 (72.3%)

# The logistic regression model estimated that the
# probability of disease resistance for the new animal
# was approximately 72.3%.

# Since the predicted probability exceeded the threshold
# value of 0.50, the animal was classified as disease
# resistant (YES).

# Interpretation:
# This animal is predicted to have a relatively high
# likelihood of disease resistance based on its breed,
# age, body weight, white blood cell count, antibody level,
# vaccination status, and mastitis status.

# Convert probability into YES/NO prediction
pred_class <- ifelse(pred_prob > 0.5,
                     "YES",
                     "NO")

pred_class

# Final Interpretation:
# YES = Predicted Disease Resistant
# NO  = Predicted Not Disease Resistant


# =====================================================
# RANDOM FOREST DISEASE RESISTANCE PREDICTION
# =====================================================

# Install package (run only once)
# install.packages("randomForest")

# Load package
library(randomForest)

# =====================================================
# TRAIN / TEST SPLIT
# =====================================================

# Ensures reproducible random sampling
set.seed(123)

# Select 70% of observations for training
train_index <- sample(
  1:nrow(dataset),
  0.7 * nrow(dataset)
)

# Create training dataset
train <- dataset[train_index, ]

# Create testing dataset
test <- dataset[-train_index, ]

# Check dimensions
dim(train)
dim(test)

# =====================================================
# BUILD RANDOM FOREST MODEL
# =====================================================

rf_model <- randomForest(
  Disease_Status ~ Breed +
    Age +
    Body_Weight +
    White_Blood_Cell_Count +
    Antibody_Level +
    Vaccination_Status +
    Mastitis_Status,
  data = train,
  ntree = 500,
  importance = TRUE
)

# View model summary
print(rf_model)

# =====================================================
# VARIABLE IMPORTANCE
# =====================================================

# Numerical importance values
importance(rf_model)
# =====================================================
# RANDOM FOREST VARIABLE IMPORTANCE
# =====================================================

# Breed
# MeanDecreaseAccuracy = 6.90
# Breed contributes to disease resistance prediction,
# but its importance is relatively low.

# Age
# MeanDecreaseAccuracy = 2.57
# Age contributes very little to prediction.

# Body_Weight
# MeanDecreaseAccuracy = 6.32
# Body weight has a small contribution to prediction.

# White_Blood_Cell_Count
# MeanDecreaseAccuracy = 7.02
# White blood cell count is an important predictor of
# disease resistance due to its relationship with immunity.

# Antibody_Level
# MeanDecreaseAccuracy = 23.36
# Antibody level is a strong predictor of disease resistance.

# Vaccination_Status
# MeanDecreaseAccuracy = 42.24
# Vaccination status is one of the most important predictors
# of disease resistance.

# Mastitis_Status
# MeanDecreaseAccuracy = 51.20
# Mastitis status is the most important predictor of disease
# resistance in the Random Forest model.

# Overall Conclusion:
# Mastitis status and vaccination status were the most
# influential variables in predicting disease resistance,
# followed by antibody level. Age, breed, and body weight
# contributed relatively little to prediction accuracy.

# Graphical importance plot
varImpPlot(rf_model)

# =====================================================
# PREDICTION ON TEST DATA
# =====================================================

rf_pred <- predict(
  rf_model,
  newdata = test
)

# =====================================================
# CONFUSION MATRIX
# =====================================================

table(
  Predicted = rf_pred,
  Actual = test$Disease_Status
)

# =====================================================
# RANDOM FOREST ACCURACY
# =====================================================

rf_accuracy <- mean(
  rf_pred == test$Disease_Status
)

rf_accuracy
# =====================================================
# RANDOM FOREST MODEL ACCURACY
# =====================================================

# Accuracy = 64.22%

# The Random Forest model correctly classified
# approximately 64.22% of cattle in the test dataset.

# This means that about 64 out of every 100 cattle
# were correctly predicted as disease resistant or
# non-disease resistant.

# Overall Conclusion:
# The Random Forest model demonstrated moderate
# predictive performance, achieving an accuracy
# of 64.22% on previously unseen data.

# Interpretation:
# <60% = Poor
# 60–70% = Fair
# 70–80% = Good
# 80–90% = Very Good
# >90% = Excellent

# =====================================================
# PREDICT A NEW ANIMAL
# =====================================================

rf_new_prediction <- predict(
  rf_model,
  newdata = new_cattle
)

rf_new_prediction

# Interpretation:
# YES = Predicted Disease Resistant
# NO  = Predicted Not Disease Resistant

# Random Forest probability prediction

rf_prob <- predict(
  rf_model,
  newdata = new_cattle,
  type = "prob"
)

rf_prob

