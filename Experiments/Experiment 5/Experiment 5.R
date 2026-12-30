#=========================================================
# Experiment 5
# Secure Coding and OWASP Compliance Analysis
#=========================================================

# Install Packages (Run only once)
# install.packages("ggplot2")

library(ggplot2)

#---------------------------------------------------------
# Create Dataset
#---------------------------------------------------------

project_data <- data.frame(
  
  Project = c("Project A",
              "Project B",
              "Project C",
              "Project D",
              "Project E"),
  
  Input_Validation = c(1,1,0,1,0),
  Authentication   = c(1,0,1,1,0),
  Access_Control   = c(1,1,0,1,1),
  Encryption       = c(1,0,1,0,1),
  Error_Handling   = c(1,1,0,0,1)
  
)

print(project_data)

#---------------------------------------------------------
# Calculate Compliance Percentage
#---------------------------------------------------------

project_data$Compliance_Percentage <-
  rowSums(project_data[,2:6])/5*100

#---------------------------------------------------------
# Compliance Status
#---------------------------------------------------------

project_data$Status <- ifelse(
  project_data$Compliance_Percentage>=80,
  "Compliant",
  "Needs Improvement"
)

#---------------------------------------------------------
# Display Final Dataset
#---------------------------------------------------------

cat("\n========== OWASP Compliance Report ==========\n")

print(project_data)

#---------------------------------------------------------
# Summary
#---------------------------------------------------------

cat("\nAverage Compliance = ",
    mean(project_data$Compliance_Percentage),"%\n")

#=========================================================
# Graph 1
# Compliance Percentage
#=========================================================

ggplot(project_data,
       aes(Project,
           Compliance_Percentage,
           fill=Status))+
  
  geom_col(width=0.6)+
  
  geom_text(aes(label=paste0(Compliance_Percentage,"%")),
            vjust=-0.4,
            family="Cambria",
            size=5)+
  
  scale_fill_manual(values=c(
    "Compliant"="#70AD47",
    "Needs Improvement"="#C00000"
  ))+
  
  labs(
    title="OWASP Compliance Percentage",
    x="Software Projects",
    y="Compliance (%)"
  )+
  
  ylim(0,110)+
  
  theme_minimal(base_family="Cambria")

#=========================================================
# Graph 2
# Compliance Status
#=========================================================

status_summary <- as.data.frame(table(project_data$Status))

colnames(status_summary) <- c("Status","Count")

ggplot(status_summary,
       aes(Status,
           Count,
           fill=Status))+
  
  geom_col(width=0.5)+
  
  geom_text(aes(label=Count),
            vjust=-0.4,
            family="Cambria",
            size=5)+
  
  scale_fill_manual(values=c(
    "Compliant"="#70AD47",
    "Needs Improvement"="#C00000"
  ))+
  
  labs(
    title="Project Compliance Status",
    x="Status",
    y="Number of Projects"
  )+
  
  theme_bw(base_family="Cambria")

#=========================================================
# Graph 3
# Individual OWASP Controls
#=========================================================

owasp_summary <- data.frame(
  
  Practice=c(
    "Input Validation",
    "Authentication",
    "Access Control",
    "Encryption",
    "Error Handling"
  ),
  
  Compliance=c(
    sum(project_data$Input_Validation),
    sum(project_data$Authentication),
    sum(project_data$Access_Control),
    sum(project_data$Encryption),
    sum(project_data$Error_Handling)
  )
  
)

ggplot(owasp_summary,
       aes(reorder(Practice,Compliance),
           Compliance,
           fill=Compliance))+
  
  geom_col(width=0.6)+
  
  coord_flip()+
  
  geom_text(aes(label=Compliance),
            hjust=-0.2,
            family="Cambria",
            size=5)+
  
  labs(
    title="OWASP Practice Compliance",
    x="Security Practice",
    y="Projects Complied"
  )+
  
  theme_minimal(base_family="Cambria")

cat("\n=============================================\n")
cat("Projects Requiring Security Improvement\n")
cat("=============================================\n")

print(subset(project_data,
             Status=="Needs Improvement"))

cat("\nExperiment Completed Successfully\n")

