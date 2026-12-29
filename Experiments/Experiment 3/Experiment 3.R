avg_security <- aggregate(Security_Score ~ Workflow,
                          data = dataset,
                          mean)

print(avg_security)

library(ggplot2)

ggplot(avg_security,
       aes(x = Workflow,
           y = Security_Score,
           fill = Workflow)) +
  geom_bar(stat = "identity", width = 0.5) +
  geom_text(aes(label = round(Security_Score,2)),
            vjust = -0.5,
            size = 5,
            family = "Cambria") +
  scale_fill_manual(values = c("DevOps"="#F4B183",
                               "DevSecOps"="#9DC3E6")) +
  labs(title="Average Security Score",
       x="Workflow",
       y="Average Score") +
  theme_classic(base_family = "Cambria")