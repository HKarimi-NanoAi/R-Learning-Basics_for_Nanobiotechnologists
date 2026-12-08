#Description : Automates analytical validation for an optical glucose biosensor. Extracts sensitivity (slope) and residual standard error (sigma) from an OLS linear model (lm) to compute Limit of Detection (LOD) and Limit of Quantification (LOQ), dynamically annotating the 
#calibration curve with regression metrics.
#_____________________________________________________________________________________________________


library(tidyverse)

sensor_df <- data.frame(
  Glucose_mM     = rep(c(1, 2, 4, 6, 8, 10), each = 3),
  Wavelength_nm  = c(
    2.1, 2.3, 2.2,    # 1 mM
    4.3, 4.5, 4.4,    # 2 mM
    8.6, 8.9, 8.7,    # 4 mM
    12.8, 13.2, 13.0, # 6 mM
    17.1, 17.5, 17.3, # 8 mM
    21.4, 21.8, 21.6  # 10 mM
  )
)

cal_model <- lm(Wavelength_nm ~ Glucose_mM, data = sensor_df)
model_summary <- summary(cal_model)

S <- coef(cal_model)[2]
sigma <- model_summary$sigma

LOQ <- (10 * sigma) / S
LOD <- (3.3 * sigma) / S

print(paste("LOD =", round(LOD, 4), "mM"))
print(paste("LOQ =", round(LOQ, 4), "mM"))

label_text <- paste0("y = ", round(S, 2), "x + ", round(coef(cal_model)[1], 2),
  "\nR² = ", round(model_summary$r.squared, 4),
  "\nLOD = ", round(LOD, 3), " mM | LOQ = ", round(LOQ, 3), " mM")

plot1 <- ggplot(sensor_df, aes(x = Glucose_mM, y = Wavelength_nm)) + 
  geom_smooth(method = "lm", se = TRUE, color = "#00A087FF", fill = "#800375", alpha = 0.8) +
  stat_summary(fun = mean, geom = "point", size = 2.5, color = "#771b0e")+
  stat_summary(fun.data = mean_sdl, fun.args = list(mult = 1), geom = 'errorbar', width = 0.2, linewidth = 0.8)+
  annotate("text", x = 3.8, y = 18, label = label_text, size = 3.5, fontface = "bold", color = '#646262')+
  theme_classic(base_size = 12) + labs(title = "Glucose Optical Biosensor Calibration Curve ", x = "Glucose Concentration(mM)" , y = "Wavelength(nm)" )

print(plot1)
