README: DISEASE RESISTANCE PREDICTION IN DAIRY CATTLE USING LOGISTIC REGRESSION AND RANDOM FOREST

=====================================================
PROJECT TITLE
=============

Disease Resistance Prediction in Dairy Cattle Using Logistic Regression and Random Forest Models

=====================================================
PROJECT OBJECTIVE
=================

The objective of this project is to identify factors associated with disease resistance in dairy cattle 
and to develop predictive models capable of classifying cattle as disease resistant or non-disease resistant.

Two modelling approaches were used:

1. Logistic Regression
2. Random Forest

The study evaluates the influence of breed, age, body weight, immune indicators, vaccination status, 
and mastitis status on disease resistance.

=====================================================
DATASET DESCRIPTION
===================

Number of Observations: 3000 Dairy Cattle

Variables:

Animal_ID
Unique identification number assigned to each animal.

Breed
Breed of dairy cattle represented numerically.

1 = Holstein Friesian
2 = Jersey
3 = Brown Swiss
4 = Ayrshire
5 = Guernsey

Sex

0 = Female
1 = Male

Age
Age of cattle measured in years.

Range: 2 – 8 years

Body_Weight
Body weight measured in kilograms (kg).

White_Blood_Cell_Count
White blood cell count used as an indicator of immune response.

Antibody_Level
Antibody concentration indicating immune strength.

Vaccination_Status

0 = Not Vaccinated
1 = Vaccinated

Mastitis_Status

0 = No Mastitis
1 = Mastitis Present

Disease_Status (Target Variable)

NO = Not Disease Resistant
YES = Disease Resistant

=====================================================
SOFTWARE USED
=============

R Programming Language

Required Packages:

car
randomForest

=====================================================
DATA IMPORT AND EXPLORATION
===========================

The dataset is imported using:

dataset <- read.csv(file.choose())

Initial exploration includes:

dim(dataset)
names(dataset)
head(dataset)
summary(dataset)

These functions provide information about:

• Number of observations
• Number of variables
• Variable names
• Sample records
• Descriptive statistics

=====================================================
DATA PREPARATION
================

Categorical variables are converted into factors:

Breed
Sex
Vaccination_Status
Mastitis_Status
Disease_Status

This allows logistic regression and random forest algorithms to correctly interpret categorical variables.

=====================================================
EXPLORATORY DATA ANALYSIS
=========================

Disease Frequency

table(dataset$Disease_Status)

Used to determine the number of resistant and non-resistant cattle.

Breed Distribution

Bar plots are generated to compare disease resistance across breeds.

Sex Distribution

Bar plots are generated to compare disease resistance across sexes.

Age Distribution

Boxplots are used to compare age distributions between resistant and non-resistant cattle.

Body Weight Distribution

Boxplots are used to compare body weight distributions between resistant and non-resistant cattle.

Age and Weight Relationship

Scatter plots and correlation analysis are performed to assess the relationship between age and body weight.

Correlation coefficient:

cor(dataset$Age,
dataset$Body_Weight)

Interpretation:

0.00 – 0.19 = Very Weak
0.20 – 0.39 = Weak
0.40 – 0.59 = Moderate
0.60 – 0.79 = Strong
0.80 – 1.00 = Very Strong

=====================================================
LOGISTIC REGRESSION MODELS
==========================

Model 1

Disease_Status ~ Age

Purpose:

To determine whether age alone influences disease resistance.

Result:

Age OR = 1.029

Interpretation:

Each additional year increases disease resistance odds by approximately 2.9%.

=====================================================

Model 2

Disease_Status ~ Age + Sex + Body_Weight

Purpose:

To evaluate basic animal characteristics.

Results:

Age OR = 1.014

Sex OR = 0.949

Body Weight OR = 1.001

Interpretation:

Age had a small positive effect.
Male cattle had slightly lower odds of disease resistance.
Body weight had a negligible effect.

=====================================================

Model 3

Disease_Status ~ Age +
Sex +
White_Blood_Cell_Count +
Antibody_Level +
Vaccination_Status +
Mastitis_Status

Purpose:

To investigate the influence of health and immunity indicators.

Results:

Age OR = 1.014

Sex OR = 0.912

White Blood Cell Count OR = 1.157

Antibody Level OR = 1.042

Vaccination Status OR = 4.181

Mastitis Status OR = 0.282

Interpretation:

Vaccinated cattle were approximately 4.18 times more likely to be disease resistant.

Cattle with mastitis had approximately 71.8% lower odds of disease resistance.

Higher white blood cell counts and antibody levels increased disease resistance.

=====================================================

Model 4

Disease_Status ~ Age +
White_Blood_Cell_Count +
Antibody_Level +
Vaccination_Status +
Mastitis_Status

Purpose:

To simplify the model by removing variables with minimal contribution.

Results:

Age OR = 1.013

White Blood Cell Count OR = 1.157

Antibody Level OR = 1.042

Vaccination Status OR = 4.176

Mastitis Status OR = 0.282

Interpretation:

Vaccination remained the strongest positive predictor.

Mastitis remained the strongest negative predictor.

=====================================================

FINAL LOGISTIC REGRESSION MODEL

Disease_Status ~ Breed +
Age +
Body_Weight +
White_Blood_Cell_Count +
Antibody_Level +
Vaccination_Status +
Mastitis_Status

Results:

Breed 2 OR = 0.528

Breed 3 OR = 0.754

Breed 4 OR = 0.726

Breed 5 OR = 0.920

Age OR = 1.061

Body Weight OR = 0.998

White Blood Cell Count OR = 1.157

Antibody Level OR = 1.042

Vaccination Status OR = 4.188

Mastitis Status OR = 0.282

Interpretation:

Vaccination status was the strongest positive predictor.

Mastitis status was the strongest negative predictor.

White blood cell count and antibody level positively influenced disease resistance.

Breed differences were observed relative to Breed 1.

=====================================================
MULTICOLLINEARITY ASSESSMENT
============================

Variance Inflation Factor (VIF) was used to assess multicollinearity.

Results:

Breed = 1.30

Age = 1.43

Body Weight = 3.07

White Blood Cell Count = 1.00

Antibody Level = 1.01

Vaccination Status = 1.00

Mastitis Status = 1.01

Interpretation:

All VIF values were below 5.

No evidence of problematic multicollinearity was detected.

=====================================================
MODEL COMPARISON USING AIC
==========================

Model 1 = 4124.644

Model 2 = 4126.675

Model 3 = 3593.522

Model 4 = 3591.970

Final Model = 3590.913

Interpretation:

Lower AIC values indicate better model performance.

The Final Model had the lowest AIC and was selected as the best logistic regression model.

=====================================================
LOGISTIC REGRESSION PREDICTION PERFORMANCE
==========================================

Accuracy:

67.87%

Interpretation:

The model correctly classified approximately 68 out of every 100 cattle.

Performance was considered moderate.

=====================================================
RANDOM FOREST MODEL
===================

A Random Forest classifier was developed using the same predictor variables.

Purpose:

To compare machine learning performance with logistic regression.

=====================================================
VARIABLE IMPORTANCE
===================

MeanDecreaseAccuracy:

Mastitis_Status = 51.20

Vaccination_Status = 42.24

Antibody_Level = 23.36

White_Blood_Cell_Count = 7.02

Breed = 6.90

Body_Weight = 6.32

Age = 2.57

Interpretation:

Mastitis status was the most important predictor.

Vaccination status was the second most important predictor.

Antibody level was the third most important predictor.

=====================================================
RANDOM FOREST PERFORMANCE
=========================

Accuracy:

64.22%

Interpretation:

The Random Forest model correctly classified approximately 64 out of every 100 cattle in the test dataset.

=====================================================
PREDICTION FOR NEW CATTLE
=========================

Example Animal:

Breed = 1

Age = 5 years

Body Weight = 600 kg

White Blood Cell Count = 8.5

Antibody Level = 80

Vaccinated = Yes

Mastitis = No

Predicted Probability:

72.30%

Predicted Class:

YES

Interpretation:

The model predicts that the animal is disease resistant with a probability of approximately 72%.

=====================================================
OVERALL CONCLUSION
==================

Both Logistic Regression and Random Forest successfully identified important predictors of disease resistance in dairy cattle.

The most influential variables were:

1. Mastitis Status
2. Vaccination Status
3. Antibody Level
4. White Blood Cell Count

Vaccinated cattle were substantially more likely to be disease resistant, whereas cattle affected by mastitis were considerably less 
likely to be disease resistant.

The Final Logistic Regression Model achieved the lowest AIC and an accuracy of 67.87%, making it the preferred model for interpretation
and disease resistance prediction in this study.
