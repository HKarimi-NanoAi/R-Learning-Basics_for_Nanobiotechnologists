#Description : Generates a publication-grade Volcano Plot for differential gene expression (DEG) analysis in nanomedicine/transcriptomics studies. Classifies genes as Up-regulated, Down-regulated, or Non-significant  using dual thresholds (|log2FC| > 1 and p < 0.05) and applies Nature-inspired color coding with dashed reference lines.
#_________________________________________________________________________________-

library(tidyverse)

set.seed(2026)
volcano_df <- data.frame(
  Gene = paste0("Gene_", 1:150),
  log2FC = c(
    rnorm(110, mean = 0, sd = 0.7),     # without severe changes
    rnorm(20, mean = 2.2, sd = 0.6),    # Up
    rnorm(20, mean = -2.2, sd = 0.6)    # Down
  ),
  pvalue = c(
    runif(110, min = 0.05, max = 0.9),  # NS
    10^(-runif(20, min = 1.6, max = 5.5)), # Up
    10^(-runif(20, min = 1.6, max = 5.5))  # Down
  )
)


volcano_df <- volcano_df %>% mutate(Regulation = case_when(log2FC > 1 & pvalue < 0.05 ~ "Up",
log2FC < -1 & pvalue < 0.05 ~ "Down", TRUE ~ "NS"))

print(table(volcano_df$Regulation))

final_plot <- ggplot(volcano_df, aes(x = log2FC, y = -log10(pvalue), color = Regulation)) +
  geom_point(alpha = 0.75, size = 2.8) +
  scale_color_manual(values = c("Down" = "#3C5488", "NS" = "gray70", "Up" = "#E64B35")) +
  geom_vline(xintercept = c(-1, 1), linetype = "dashed", color = "gray40") +
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "gray40") +
  labs(title = "Volcano Plot of Differentially Expressed Genes", x = "Log2 Fold Change", y = "-Log10 (P-value)")+
  theme_classic(base_size = 12)

print(final_plot)
