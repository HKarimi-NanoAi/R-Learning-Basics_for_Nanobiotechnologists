#Description : Performs Principal Component Analysis (PCA) with Z-score scaling (prcomp) across five metabolic, inflammatory, and biosensor parameters (Glucose, LDL, TG, CRP, and Biosensor_nA). Projects 
#patient cohorts (Healthy, Pre_Risk, High_Risk) onto PC1/PC2 space with 95% confidence ellipses (stat_ellipse) and NPG color styling.
#_______________________________________________________________________________________

library(tidyverse)
library(ggsci)


set.seed(42)
multi_df <- data.frame(
  Group = factor(
    rep(c("Healthy", "Pre_Risk", "High_Risk"), each = 10),
    levels = c("Healthy", "Pre_Risk", "High_Risk")
  ),
  Glucose_mg_dL = c(rnorm(10, 88, 6),   rnorm(10, 118, 8),  rnorm(10, 165, 14)),
  LDL_mg_dL     = c(rnorm(10, 95, 10),  rnorm(10, 135, 12), rnorm(10, 175, 15)),
  TG_mg_dL      = c(rnorm(10, 110, 15), rnorm(10, 165, 18), rnorm(10, 235, 25)),
  CRP_mg_L      = c(rnorm(10, 1.2, 0.4),rnorm(10, 4.5, 1.1),rnorm(10, 11.5, 2.5)),
  Biosensor_nA  = c(rnorm(10, 14, 2.0), rnorm(10, 36, 4.5), rnorm(10, 68, 7.0))
)

pca_model <- prcomp(multi_df[,-1], scale = TRUE)
pca_scores <- as.data.frame(pca_model$x)
pca_scores$Group <- multi_df$Group

var_explained <- round(summary(pca_model)$importance[2, 1:2]*100, 1)
print(var_explained)

plot1 <- ggplot(pca_scores, aes(x = PC1, y = PC2, color = Group, fill = Group))+
stat_ellipse(geom = "polygon", alpha = 0.2, level = 0.95)+
geom_point(size = 3.5) +
labs(title =  "Multibiomarker PCA Clinical Stratification", x = paste0("PC1 (",var_explained[1],"%)"), y = paste0("PC2 (", var_explained[2], "%)"))+ scale_fill_npg()
theme_classic(base_size = 12) 

print(plot1)
