############################################################
# Taxonomic DNA Coverage Efficiency by Earthworm Family
# Author: Praddum Kumar Namdev
# Description: Generates horizontal bar plot showing DNA
# coverage percentage across earthworm families in India
############################################################

# Load required libraries
library(ggplot2)
library(dplyr)

# Load dataset
data <- read.csv("data/Earthworm_dataset.csv")

# Prepare coverage dataset
coverage_data <- data %>%
  select(Family, Coverage) %>%
  arrange(Coverage) %>%
  mutate(Family = factor(Family, levels = Family))

# Generate plot
p <- ggplot(coverage_data, aes(x = Family, y = Coverage, fill = Coverage)) +
  
  geom_bar(stat = "identity",
           color = "#2C3E50",
           linewidth = 0.5,
           width = 0.7) +
  
  geom_text(aes(label = paste0(sprintf("%.1f", Coverage), "%")),
            hjust = -0.2,
            size = 3.8,
            fontface = "bold") +
  
  scale_fill_gradient(low = "#D5DBDB",
                      high = "#1B4F72",
                      name = "Coverage %") +
  
  coord_flip() +
  
  scale_y_continuous(limits = c(0,120),
                     breaks = seq(0,100,20),
                     expand = c(0,0)) +
  
  theme_minimal() +
  theme(
    axis.text.y = element_text(size = 11, face = "bold"),
    axis.text.x = element_text(size = 11),
    axis.title = element_text(size = 12, face = "bold"),
    legend.position = "right",
    legend.title = element_text(size = 10, face = "bold"),
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),
    axis.line.x = element_line(color = "black", linewidth = 0.5),
    plot.title = element_text(hjust = 0.5, size = 14, face = "bold")
  ) +
  
  labs(
    title = "Taxonomic DNA Coverage Efficiency by Earthworm Family",
    x = "Earthworm Family",
    y = "Taxonomic Coverage (%)"
  )

# Save figure
ggsave(
  "results/Enhanced_Coverage_Efficiency_600DPI.tiff",
  plot = p,
  device = "tiff",
  width = 11,
  height = 7,
  units = "in",
  dpi = 600,
  compression = "lzw"
)