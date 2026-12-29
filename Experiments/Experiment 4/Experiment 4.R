#=========================================================
# Experiment 4: Security Risk Matrix Simulation
#=========================================================

# Install package (Run only once)
# install.packages("ggplot2")

library(ggplot2)

#-------------------------------
# Sample Risk Data
#-------------------------------
risk_data <- data.frame(
  Threat = c("SQL Injection",
             "Phishing",
             "Malware",
             "DDoS",
             "Weak Password",
             "Insider Attack",
             "Ransomware",
             "Data Breach"),
  
  Likelihood = c(5,4,4,3,5,2,5,4),
  Impact = c(5,3,4,5,3,5,5,4)
)

#-------------------------------
# Calculate Risk Score
#-------------------------------
risk_data$Risk_Score <- risk_data$Likelihood * risk_data$Impact

#-------------------------------
# Classify Risk Level
#-------------------------------
risk_data$Risk_Level <- cut(
  risk_data$Risk_Score,
  breaks = c(0,4,9,16,25),
  labels = c("Low","Medium","High","Critical")
)

#-------------------------------
# Display Risk Table
#-------------------------------
cat("\n========== SECURITY RISK DATA ==========\n")
print(risk_data)

#=========================================================
# GRAPH 1 : Likelihood vs Impact
#=========================================================

ggplot(risk_data,
       aes(x = Likelihood,
           y = Impact,
           color = Risk_Level,
           size = Risk_Score)) +
  
  geom_point(alpha = 0.9) +
  
  geom_text(aes(label = Threat),
            vjust = -0.8,
            family = "Cambria",
            size = 3.8) +
  
  scale_color_manual(values = c(
    "Low"="#70AD47",
    "Medium"="#FFD966",
    "High"="#ED7D31",
    "Critical"="#C00000"
  )) +
  
  labs(
    title = "Security Risk Matrix",
    x = "Likelihood",
    y = "Impact",
    color = "Risk Level"
  ) +
  
  theme_bw(base_family = "Cambria")

#=========================================================
# GRAPH 2 : Risk Level Distribution
#=========================================================

risk_summary <- as.data.frame(table(risk_data$Risk_Level))
colnames(risk_summary) <- c("Risk_Level","Count")

ggplot(risk_summary,
       aes(x = Risk_Level,
           y = Count,
           fill = Risk_Level)) +
  
  geom_col(width = 0.6) +
  
  geom_text(aes(label = Count),
            vjust = -0.5,
            family = "Cambria",
            size = 5) +
  
  scale_fill_manual(values = c(
    "Low"="#70AD47",
    "Medium"="#FFD966",
    "High"="#ED7D31",
    "Critical"="#C00000"
  )) +
  
  labs(
    title = "Risk Level Distribution",
    x = "Risk Level",
    y = "Number of Risks"
  ) +
  
  theme_minimal(base_family = "Cambria")

#=========================================================
# GRAPH 3 : Risk Score by Threat
#=========================================================

ggplot(risk_data,
       aes(x = reorder(Threat, Risk_Score),
           y = Risk_Score,
           fill = Risk_Level)) +
  
  geom_col(width = 0.65) +
  
  coord_flip() +
  
  geom_text(aes(label = Risk_Score),
            hjust = -0.2,
            family = "Cambria",
            size = 4) +
  
  scale_fill_manual(values = c(
    "Low"="#70AD47",
    "Medium"="#FFD966",
    "High"="#ED7D31",
    "Critical"="#C00000"
  )) +
  
  labs(
    title = "Risk Score by Threat",
    x = "Threat",
    y = "Risk Score"
  ) +
  
  theme_minimal(base_family = "Cambria")

#=========================================================
# Summary
#=========================================================

cat("\n========== RISK SUMMARY ==========\n")
print(risk_summary)

cat("\nExperiment Completed Successfully\n")

