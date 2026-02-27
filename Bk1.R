# 1. Now R will recognize the library
library(caTools)
# 2. Load the data
data <- read.csv("Assignment_Logistic_Regression_Data.csv")
# 3. Check if it worked
head(data)
# Set seed for reproducible results
set.seed(100)

# Split 70% training, 30% testing
spl <- sample.split(data$Mortality, SplitRatio = 0.7)
train <- subset(data, spl == TRUE)
test <- subset(data, spl == FALSE)

# Q1(i) Answer:
nrow(train) 

# Q1(ii) Answer:
mean(train$Mortality)
# Build model using all variables
MortalityModel <- glm(Mortality ~ ., data = train, family = "binomial")
# Q2(i) View summary
summary(MortalityModel)
# Define the patient profile
patient <- data.frame(Age=60, Gender="Male", Race="R1", Temperature=36, 
                      RespirationRate=25, HeartRate=90, SystolicBP=95, 
                      DiastolicBP=60, SpO2=100, Haemoglobin=8.3, 
                      NumWBC=10, ArterialpO2=80, Creatinine=100, 
                      Urea=6.5, GCS=15)
# Predict probability of death
prob_death <- predict(MortalityModel, newdata = patient, type = "response")

# Q3 Survival Probability (1 - death)
(1 - prob_death) * 100
# Predict on the 30% test set
predictTest <- predict(MortalityModel, newdata = test, type = "response")

# Q4(i) Accuracy with 0.1 threshold
table(test$Mortality, predictTest > 0.1)

# Q4(iii) Baseline Accuracy
table(test$Mortality)