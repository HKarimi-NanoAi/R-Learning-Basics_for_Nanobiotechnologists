#Description : Evaluates the analytical selectivity of an optical glucose biosensor against common physiological interferents (Fructose, Lactose, Uric Acid, and Ascorbic Acid). Plots Mean ± SD bar graphs styled with the NPG palette and annotates pairwise t-test significance levels (ggpubr) relative to the Glucose reference.
#____________________________________________________


library(tidyverse)
library(ggpubr)
library(ggsci)

selectivity_df <- data.frame(
  Analyte = factor(
    rep(c("Glucose", "Fructose", "Lactose", "Uric_Acid", "Ascorbic_Acid"), each = 3),
    levels = c("Glucose", "Fructose", "Lactose", "Uric_Acid", "Ascorbic_Acid")
  ),
  Signal_nm = c(
    21.4, 21.8, 21.6,  
    1.8,  2.1,  1.9,   
    1.5,  1.7,  1.6,   
    2.2,  2.5,  2.3,   
    1.9,  2.2,  2.0    
  )
)

plot1 <- ggplot(selectivity_df, aes(x = Analyte, y = Signal_nm, fill = Analyte))+
stat_summary(fun = mean, geom = "bar", width = 0.6, color = "#4f8d4f")+
stat_summary(fun.data = mean_sdl, fun.args = list(mult =1), geom = "errorbar", width = 0.15, linewidth = 0.8)+
stat_compare_means(method = "t.test", ref.group = "Glucose", label = "p.signif", label.y = 24) + ylim(0,26) +
scale_fill_npg() + theme_classic(base_size = 12)+ theme(axis.text.x = element_text(angle = 45, hjust = 1, face = "bold"))+
labs(title = "Selectivity graph for Glucose vs \nFructose, Lactose, Uric_Acid, Ascorbic_Acid", x = "Analyte", y = "Signal(nm)")

print(plot1)
