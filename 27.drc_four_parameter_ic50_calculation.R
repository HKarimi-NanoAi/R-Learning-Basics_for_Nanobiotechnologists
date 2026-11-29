#Description : Fits a 4-parameter log-logistic (LL.4) dose-response model using the drc package on MTT cytotoxicity data. Calculates exact IC50 
#and IC90 effective doses along with standard errors and 95% delta confidence intervals comparing Free Drug vs. Targeted NPs.
#_____________________________________________________________________________

library(drc)
library(tidyverse)
library(ggsci)

#MTT Assay
mtt_df <- data.frame(
  Treatment = rep(c("Free_Drug", "Targeted_NP"), each = 15),
  Concentration = rep(rep(c(0.1, 1, 10, 100, 1000), each = 3), 2),
  Viability = c(
    # Free_Drug
    98, 96, 97,
    92, 90, 91,
    78, 75, 76,
    52, 48, 50,
    25, 22, 24,
    # Targeted_NP
    95, 93, 94,
    80, 77, 79,
    46, 42, 44,
    18, 15, 17,
    8,  6,  7
  )
)

ic50_model <- drm(Viability ~ Concentration, curveid = Treatment, data = mtt_df, fct = LL.4())

ed <- ED(ic50_model, respLev = c(50,90) , interval = "delta")
