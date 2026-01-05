# Load required library
library(dplyr)

# Import dataset
ai_jobs <- read.csv("AI Impact on Jobs.csv", stringsAsFactors = FALSE)

# View structure and first rows
str(ai_jobs)
head(ai_jobs)

# Convert categorical variables to factors
ai_jobs$Education <- as.factor(ai_jobs$Education)
ai_jobs$Risk_Cat <- as.factor(ai_jobs$Risk_Cat)

# Create contingency table
table_data <- table(ai_jobs$Education, ai_jobs$Risk_Cat)

# Display contingency table
table_data

# Perform Chi-square test
chi_result <- chisq.test(table_data)

# Display Chi-square test result
chi_result
