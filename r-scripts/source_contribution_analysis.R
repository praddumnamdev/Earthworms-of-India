############################################################
# Source Contribution Analysis: Indian vs International DNA
# Author: Praddum Kumar Namdev
# Description: Generates grouped bar plot comparing DNA
# sequences from Indian specimens and international sources
############################################################

# Load required libraries
library(ggplot2)
library(dplyr)
library(tidyr)

# Load dataset
data <- read.csv("data/Earthworm_dataset.csv")

# Prepare data for plotting
data_long <- data %>%
  mutate(Family = factor(Family, levels = Family)) %>%
  pivot_longer(cols = c(Indian_Specimens, International_Sources),
               names_to = "Source",
               values_to = "Sequence_Count") %>%
  mutate(Source = factor(Source,
                         levels = c("Indian_Specimens",
                                    "International_Sources"),
                         labels = c("Indian Specimens",
                                    "International Sources")))

# Create grouped bar chart
p <- ggplot(data_long,
            aes(x = Family, y = Sequence_Count, fill = Source)) +
  geom_bar(stat = "identity",
           position = position_dodge(width = 0.8),
           color = "black",
           linewidth = 0.3,
           width = 0.7) +
  
  geom_text(aes(label = Sequence_Count),
            position = position_dodge(width = 0.8),
            vjust = -0.5,
            size = 3.5,
            fontface = "bold") +
  
  scale_fill_manual(values = c(
    "Indian Specimens" = "#C2E0C6",
    "International Sources" = "#FFF9AE"
  )) +
  
  scale_y_continuous(expand = expansion(mult = c(0,0.15)),
                     limits = c(0,50)) +
  
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45,
                               hjust = 1,
                               size = 11,
                               face = "bold"),
    axis.text.y = element_text(size = 11),
    axis.title = element_text(size = 12, face = "bold"),
    legend.position = "top",
    legend.title = element_blank(),
    legend.text = element_text(size = 11, face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.title = element_text(hjust = 0.5,
                              size = 13,
                              face = "bold")
  ) +
  
  labs(
    title = "Source Contribution Analysis: Indian vs International DNA Sequences",
    x = "Earthworm Family",
    y = "Number of DNA Sequences"
  )

# Save output figure
ggsave(
  "results/Source_Contribution_Analysis_600DPI.tiff",
  plot = p,
  device = "tiff",
  width = 12,
  height = 7,
  units = "in",
  dpi = 600,
  compression = "lzw"
)