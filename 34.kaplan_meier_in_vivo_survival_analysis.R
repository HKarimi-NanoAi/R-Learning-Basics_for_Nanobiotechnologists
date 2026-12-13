#Description :Performs Kaplan-Meier survival analysis (survival & survminer) on in vivo tumor-bearing mouse models comparing Control, Free Drug, and Targeted Nanoparticles over a 60-day study period. Handles 
#right-censored survival data, computes the Log-rank p-value and renders a publication-grade survival curve with the NPG palette.
#________________________________________________________________________________

library(survival)
library(survminer)


survival_df <- data.frame(
  Treatment = factor(
    rep(c("Control", "Free_Drug", "Targeted_NP"), each = 10),
    levels = c("Control", "Free_Drug", "Targeted_NP")
  ),
  Days = c(
    
    14, 16, 18, 19, 21, 22, 24, 25, 27, 29,
    
    24, 27, 30, 33, 35, 38, 41, 44, 48, 52,
    
    42, 49, 55, 60, 60, 60, 60, 60, 60, 60
  ),
  Status = c(
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 0, 0, 0, 0, 0, 0, 0
  )
)

surv_obj <- Surv(time = survival_df$Days, event = survival_df$Status)
km_fit <- survfit(surv_obj~Treatment, data = survival_df)
print(km_fit)

plot1 <- ggsurvplot(km_fit, data = survival_df, pval = TRUE, risk.table = TRUE, palette = "npg", size = 1.2,
xlab = "Time (Days)", ylab = "Survival Probability", title = "Kaplan-Meier Survival Analysis of Tumor-Bearing Mice", legend.title = "Treatment" , legend.labs = c("Control", "Free_Drug", "Targeted_NP"))

print(plot1)
