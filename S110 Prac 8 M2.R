# Load required library
library(dplyr)

# Import dataset
maintenance <- read.csv("maintenance_records.csv")

# View structure
str(maintenance)
head(maintenance)

# Convert categorical variables to factors
maintenance$maintenance_type <- as.factor(maintenance$maintenance_type)
maintenance$facility_location <- as.factor(maintenance$facility_location)

# Two-Way ANOVA
anova_result <- aov(total_cost ~ maintenance_type * facility_location,
                    data = maintenance)

# Display ANOVA table
summary(anova_result)

