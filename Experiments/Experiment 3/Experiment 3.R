# ===============================================
# Experiment 3
# Comparative Analysis of DevOps and DevSecOps
# Using MVN Data Generation and Rule-Based Simulation
# ===============================================

# Install packages (Run only once)
# install.packages("MASS")
# install.packages("ggplot2")

# Load libraries
library(MASS)
library(ggplot2)

# Set seed for reproducibility
set.seed(123)

# Mean values for Build Time, Deployment Success, Security Score
mean_values <- c(80, 75, 70)

# Covariance matrix
cov_matrix <- matrix(c(
  100, 40, 30,
  40,100, 20,
  30, 20,100
), nrow = 3, byrow = TRUE)

# Generate synthetic MVN dataset
mvn_data <- mvrnorm(
  n = 100,
  mu = mean_values,
  Sigma = cov_matrix
)

# Create data frame
dataset <- data.frame(
  Build_Time = round(mvn_data[,1],2),
  Deployment_Success = round(mvn_data[,2],2),
  Security_Score = round(mvn_data[,3],2)
)

# Rule-Based Simulation (RBS)
dataset$Workflow <- ifelse(
  dataset$Security_Score >= 75,
  "DevSecOps",
  "DevOps"
)

# Display first records
cat("\n===== Sample Dataset =====\n")
print(head(dataset))

# Summary statistics
cat("\n===== Summary Statistics =====\n")
print(summary(dataset))

# Average Build Time
cat("\n===== Average Build Time =====\n")
print(aggregate(Build_Time ~ Workflow,
                dataset,
                mean))

# Average Deployment Success
cat("\n===== Average Deployment Success =====\n")
print(aggregate(Deployment_Success ~ Workflow,
                dataset,
                mean))

# Average Security Score
cat("\n===== Average Security Score =====\n")
print(aggregate(Security_Score ~ Workflow,
                dataset,
                mean))

# Boxplot Comparison
ggplot(dataset,
       aes(x = Workflow,
           y = Security_Score,
           fill = Workflow)) +
  geom_boxplot(width = 0.6) +
  labs(
    title = "DevOps vs DevSecOps Security Comparison",
    x = "Workflow",
    y = "Security Score"
  ) +
  theme_minimal(base_family = "Cambria") +
  scale_fill_manual(values = c(
    "DevOps" = "#F4B183",
    "DevSecOps" = "#9DC3E6"
  ))

# Bar Chart - Average Security Score
avg_security <- aggregate(Security_Score ~ Workflow,
                          dataset,
                          mean)

ggplot(avg_security,
       aes(x = Workflow,
           y = Security_Score,
           fill = Workflow)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = round(Security_Score,2)),
            vjust = -0.5,
            family = "Cambria") +
  labs(
    title = "Average Security Score",
    x = "Workflow",
    y = "Mean Security Score"
  ) +
  theme_minimal(base_family = "Cambria") +
  scale_fill_manual(values = c(
    "DevOps" = "#F4B183",
    "DevSecOps" = "#9DC3E6"
  ))

cat("\n=========================================\n")
cat("Experiment Completed Successfully\n")
cat("=========================================\n")