#Description : Evaluates skewed clinical serum biomarker concentrations across disease stages (Healthy, Early_Stage, Advanced_Stage) containing 
#               biological outliers. Verifies non-normality via Shapiro-Wilk, performs Kruskal-Wallis and pairwise Wilcoxon tests (ggpubr), and renders boxplots overlaid with jittered raw data points (NPG palette).
#________________________________________________________________

library(tidyverse)
library(ggpubr)
library(ggsci)


clinical_df <- data.frame(
  Group = factor(
    rep(c("Healthy", "Early_Stage", "Advanced_Stage"), each = 8),
    levels = c("Healthy", "Early_Stage", "Advanced_Stage")
  ),
  Biomarker_pg_mL = c(
    # Healthy 
    8.2, 9.5, 10.1, 11.0, 9.8, 10.5, 11.2, 24.5,
    # Early_Stage 
    28.0, 31.5, 34.2, 29.8, 36.0, 33.1, 35.5, 62.0,
    # Advanced_Stage 
    68.5, 74.0, 79.2, 71.8, 85.0, 77.4, 82.1, 135.0
  )
)

shp_test <- shapiro.test(clinical_df$Biomarker_pg_mL)
print("Shapiro test result:")
print(shp_test)

krs_w <- kruskal.test(Biomarker_pg_mL ~ Group, data = clinical_df)
print("Kruska wallis result:")
print(krs_w)


plot1 <- ggplot(clinical_df, aes(x = Group, y = Biomarker_pg_mL, fill = Group))+
geom_boxplot(width = 0.5, alpha = 0.85, outlier.shape = NA)+
geom_jitter(width = 0.12, size = 2.2, color = "black")+
stat_compare_means(method = "kruskal.test", label.y = 152) + ylim(0, 162)+ scale_fill_npg()+
stat_compare_means(method = "wilcox.test", ref.group = "Healthy", label = "p.signif", label.y = 140) + theme_classic(base_size = 12)+
labs(title = "Serum Biomarker Levels Across Clinical Stages", x = "Group", y = "Biomarker Concentration (pg/mL)")

print(plot1)
