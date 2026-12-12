# Description : Performs hierarchical clustering and generates a row-scaled multi-parameter heatmap using pheatmap. Compares physicochemical properties (particle size, zeta potential, encapsulation efficiency) alongside biological potency metrics (IC50 and Bax gene fold change) across five nanocarrier platforms.
#____________________________________________________________________________________


library(pheatmap)

nano_matrix <- matrix(
  c(
    # Liposome, Polymeric_NP, Gold_NP, SLN, Targeted_Hybrid
    115.2, 142.5, 45.8,  168.0, 98.4,   # Particle_Size_nm 
    -24.5, -18.2, -31.0, -15.4, -28.6,  # Zeta_Potential_mV 
    78.4,  84.2,  62.0,  71.5,  91.8,   # Encapsulation_Eff_pct 
    45.2,  32.8,  58.4,  41.0,  6.3,    # IC50_ug_mL 
    4.2,   6.8,   3.5,   5.1,   12.1    # Bax_Fold_Change 
  ),
  nrow = 5,
  byrow = TRUE
)

rownames(nano_matrix) <- c(
  "Particle_Size_nm",
  "Zeta_Potential_mV",
  "Encapsulation_Eff_pct",
  "IC50_ug_mL",
  "Bax_Fold_Change"
)

colnames(nano_matrix) <- c(
  "Liposome",
  "Polymeric_NP",
  "Gold_NP",
  "SLN",
  "Targeted_Hybrid"
)

pheatmap(nano_matrix, scale = "row", clustering_distance_rows = "euclidean", clustering_distance_cols = "euclidean", display_numbers = TRUE,
number_format = "%.1f", number_color = "black", border_color = "white", fontsize = 11,  main = "Multi-Parameter Profiling of Drug Nanocarriers") 
