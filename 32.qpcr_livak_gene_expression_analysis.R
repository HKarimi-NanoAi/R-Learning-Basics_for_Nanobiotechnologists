#Description : Automates Real-Time qPCR relative gene expression analysis using the Livak (2^-ΔΔCt) method. Normalizes pro-apoptotic Bax Ct values against GAPDH reference gene, plots Mean ± SD fold-change bars with a baseline control threshold (y = 1), and annotates t-test significance levels (ggpubr) styled with the NPG palette.
#_________________________________________________________________________________________

library(tidyverse)
library(ggpubr)
library(ggsci)

qpcr_raw <- data.frame(
  Group = factor(
    rep(c("Control", "Free_Drug", "Targeted_NP"), each = 3),
    levels = c("Control", "Free_Drug", "Targeted_NP")
  ),
  Ct_Bax   = c(24.1, 24.3, 24.2,   # Control
               22.8, 22.6, 22.7,   # Free_Drug
               20.5, 20.3, 20.4),  # Targeted_NP
  Ct_GAPDH = c(18.0, 18.2, 18.1,   # Control
               18.1, 17.9, 18.0,   # Free_Drug
               18.0, 17.8, 17.9)   # Targeted_NP
)

qpcr_results <- qpcr_raw %>%
mutate(Delta_Ct = Ct_Bax - Ct_GAPDH) %>%
mutate(Mean_Control_dCt = mean(Delta_Ct[Group == "Control"]),
Delta_Delta_Ct = Delta_Ct - Mean_Control_dCt,
Fold_Change = 2^(-Delta_Delta_Ct))

print(qpcr_results)

plot1 <- ggplot(qpcr_results, aes(x = Group, y = Fold_Change, fill = Group))+
stat_summary(fun = mean, geom = "bar", width = 0.55, color = "black")+
stat_summary(fun.data = mean_sdl, fun.args = list(mult =1), geom = "errorbar", width = 0.15, linewidth = 0.8)+
geom_hline(yintercept = 1, linetype = "dashed", color = "#865a5a")+
stat_compare_means(method = "t.test", ref.group = "Control", label = "p.signif", label.y = 13.5)+ ylim(0, 15)+
scale_fill_npg()+theme_classic(base_size = 12) +
labs(title =  "Relative Expression of Bax Gene", x = "Group",y = "Relative Fold Change (2^-ΔΔCt)")

print(plot1)
