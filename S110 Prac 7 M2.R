library(dplyr)

# Read dataset
students <- read.csv("python_learning_exam_performance.csv")

# Check column names (optional but good practice)
colnames(students)

# Convert prior programming experience to factor
students$prior_prog <- as.factor(students$prior_prog)

# One-way ANOVA: final exam score by prior programming experience
anova_result <- aov(final_exam_score
 ~ prior_prog, data = students)

# ANOVA table
summary(anova_result)

