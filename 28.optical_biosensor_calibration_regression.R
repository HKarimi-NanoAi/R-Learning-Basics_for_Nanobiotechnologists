#Description : Evaluates the analytical performance of an optical glucose biosensor (wavelength shift vs. concentration). Computes Pearson 
#correlation, fits an ordinary least squares linear regression model (lm), and plots the calibration curve with 95% confidence intervals using ggplot2.
#_________________________________________________________________________________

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

cor_result <- cor.test(sensor_df$Glucose_mM, sensor_df$Wavelength_nm, method = "pearson")
col_model <- lm(Wavelength_nm ~ Glucose_mM, data = sensor_df)
print(summary(col_model))


plot1 <- ggplot(sensor_df, aes(x = Glucose_mM, y = Wavelength_nm)) + 
  geom_smooth(method = "lm", se = TRUE, color = "#00A087FF", fill = "#800375", alpha = 0.8) +
  stat_summary(fun = mean, geom = "point", size = 2.5, color = "black")+
  stat_summary(fun.data = mean_sdl, fun.args = list(mult = 1), geom = 'errorbar', width = 0.2, linewidth = 0.8)+
  theme_classic(base_size = 12) + labs(title = "Optical Biosensor Calibration Curve ", x = "Glucose Concentration(mM)" , y = "Wavelength(nm)" )

print(plot1)
