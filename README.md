A logistic regression model to predict patient mortality using ICU clinical data.
Developed in R using the caTools library for data processing.
Data loaded from 1400 patient record in CSV file.
Data is partitioned into 70% training and 30% testing sets using set.seed(100).
Used the glm() function with the binomial family to fit the regression model.
Identified significant predictors like Age, GCS, SpO2, and Urea via p-value analysis.
Calculated survival probability for individual patient profiles using the predict() function.
Created a Confusion Matrix with a 0.1 threshold to minimize clinical false negatives.
Evaluated model accuracy against a baseline "always survive" prediction strategy.
Selected the logistic model for clinical use due to its ability to identify high-risk patients.
