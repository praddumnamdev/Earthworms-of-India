############################################################
# Taxonomic Distribution of Earthworm Families in India
# Author: Praddum Kumar Namdev
# Description: Generates pie chart showing family distribution
############################################################

# Load libraries
library(ggplot2)
library(dplyr)
library(ggrepel)
library(RColorBrewer)
library(scales)

# Read dataset
data <- read.csv("data/Earthworm_dataset.csv")

# Process data
data <- data %>%
  arrange(desc(Species_Count)) %>%
  mutate(Family = factor(Family, levels = Family)) %>%
  mutate(
    prop = Species_Count / sum(Species_Count) * 100,
    cumulative = rev(cumsum(rev(prop))),
    midpoint = cumulative - prop / 2,
    label = paste0(Family, "\n", round(prop,1), "%")
  )

# Generate pie chart
p <- ggplot(data, aes(x = "", y = prop, fill = Family)) +
  geom_bar(stat = "identity", width = 1, color = "white", linewidth = 0.3) +
  coord_polar(theta = "y", start = 0) +
  
  scale_fill_manual(values = colorRampPalette(brewer.pal(9,"Pastel1"))(9)) +
  
  geom_label_repel(
    aes(y = midpoint, label = label),
    size = 3.2,
    nudge_x = 0.75,
    show.legend = FALSE,
    fontface = "bold",
    color = "black",
    label.size = NA,
    segment.color = "grey50",
    fill = alpha("white",0.7)
  ) +
  
  theme_void() +
  theme(
    legend.position = "right",
    legend.title = element_text(size = 11, face = "bold"),
    plot.title = element_text(hjust = 0.5, size = 14, face = "bold"),
    plot.background = element_rect(fill = "white", color = NA)
  ) +
  
  labs(
    title = "Taxonomic Distribution of Earthworm Species in India",
    fill = "Family"
  )

# Save figure
ggsave(
  "results/Taxonomic_PieChart_600DPI.tiff",
  plot = p,
  device = "tiff",
  width = 10,
  height = 8,
  units = "in",
  dpi = 600,
  compression = "lzw"
)
