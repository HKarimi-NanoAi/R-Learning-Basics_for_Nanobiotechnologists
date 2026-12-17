#Description : Evaluates the clinical diagnostic accuracy of a biosensor (Healthy vs. Disease, n = 30 each) using Receiver Operating Characteristic (ROC) analysis via the pROC package. Computes Area Under the Curve (AUC) with 95% confidence intervals, 
#extracts the optimal diagnostic threshold (Youden's index), and renders a publication-ready ROC plot with ggroc().
#_________________________________________________________________________________________


library(tidyverse)
library(pROC)


set.seed(123)
roc_df <- data.frame(
  Status = factor(
    rep(c("Healthy", "Disease"), each = 30),
    levels = c("Healthy", "Disease")
  ),
  Sensor_Signal = c(
    rnorm(30, mean = 22, sd = 6.5),  # Healthy people
    rnorm(30, mean = 36, sd = 7.5)   # Patients
  )
)

roc_obj <- roc(response = roc_df$Status, predictor = roc_df$Sensor_Signal)

auc_val <- round(auc(roc_obj), 3)
ci_val <- round(ci.auc(roc_obj), 3)

best_threshold <- coords(roc_obj, "best", ret = c("threshold", "specificity", "sensitivity"))
print(best_threshold)

plot1 <- ggroc(roc_obj, color = "#E64B35", linewidth = 1.3)+
geom_abline(slope = 1, intercept = 1, linetype = "dashed", color = "gray50")+
annotate("text", x = 0.35, y = 0.25, label = paste0("AUC = ", auc_val, "\n95% CI: ", ci_val[1], " - ", ci_val[3]), size = 4.5, fontface = "bold")+
labs(title = "ROC Curve for Biosensor Diagnostic Performance", x = "Specificity", y = "Sensitivity")+
theme_classic(base_size = 12)

print(plot1)
