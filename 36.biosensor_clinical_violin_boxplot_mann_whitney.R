#Description : Performs clinical validation of an electrochemical/optical biosensor on human serum samples (Healthy vs. Cancer, n = 12 each). 
#Assesses non-normality via Shapiro-Wilk, executes a Mann-Whitney U (Wilcoxon rank-sum) test, and renders a hybrid Violin + Boxplot + Jitter visualization with bracketed p-value annotation (ggpubr).
#______________________________________________________________________________________________________
library(tidyverse)
library(ggpubr)
library(ggsci)


sensor_clinical_df <- data.frame(
  Status = factor(
    rep(c("Healthy", "Cancer"), each = 12),
    levels = c("Healthy", "Cancer")
  ),
  Signal_nA = c(
    # Healthy 
    11.2, 12.5, 13.0, 11.8, 14.2, 12.1, 13.5, 12.8, 15.0, 11.9, 13.2, 22.5,
    # Cancer 
    48.5, 52.0, 55.4, 49.8, 61.2, 53.5, 57.0, 51.2, 64.5, 54.8, 59.0, 92.0
  )
)


shp_test <- shapiro.test(sensor_clinical_df$Signal_nA)
print(shp_test)

mw_test <- wilcox.test(Signal_nA ~ Status, data = sensor_clinical_df)
print(mw_test)

plot1 <- ggplot(sensor_clinical_df, aes(x = Status, y = Signal_nA, fill = Status))+
geom_violin(trim = FALSE, alpha = 0.45)+ 
geom_boxplot(width = 0.2, fill = "white", outlier.shape = NA)+
geom_jitter(width = 0.08, size = 2.5, color = "black")+
stat_compare_means(method = "wilcox.test", comparisons = list(c("Healthy", "Cancer")), label = "p.format", label.y = 102)+ ylim(0,112)+
scale_fill_npg() + theme_classic(base_size = 12) + labs (title = "Biosensor Clinical Validation: Healthy vs. Cancer Serum", x = "Clinical Group", y = "Sensor Response (nA)")

print(plot1)
