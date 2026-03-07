############################################################
# Taxonomic Coverage Analysis: Species vs DNA Sequences
# Author: Praddum Kumar Namdev
# Description: Generates grouped bar chart comparing total
# species and available DNA sequences for earthworm families
############################################################

# Load libraries
library(ggplot2)
library(dplyr)
library(tidyr)

# Read dataset
data <- read.csv("data/Earthworm_dataset.csv")

# Reshape and sort data
data_long <- data %>%
  arrange(desc(Total_Species)) %>%
  mutate(Family = factor(Family, levels = Family)) %>%
  pivot_longer(cols = c(Total_Species, DNA_Sequences),
               names_to = "Category",
               values_to = "Count") %>%
  mutate(Category = factor(Category,
                           levels = c("Total_Species", "DNA_Sequences"),
                           labels = c("Total Species in India",
                                      "Available DNA Sequences")))

# Generate grouped bar chart
p <- ggplot(data_long, aes(x = Family, y = Count, fill = Category)) +
  geom_bar(stat = "identity",
           position = position_dodge(width = 0.8),
           color = "black",
           linewidth = 0.3,
           width = 0.7) +
  
  geom_text(aes(label = Count),
            position = position_dodge(width = 0.8),
            vjust = -0.5,
            size = 3.5,
            fontface = "bold") +
  
  scale_fill_manual(values = c(
    "Total Species in India" = "#AED6F1",
    "Available DNA Sequences" = "#F9E79F"
  )) +
  
  scale_y_continuous(expand = expansion(mult = c(0, 0.15))) +
  
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1,
                               size = 11, face = "bold"),
    axis.text.y = element_text(size = 11),
    axis.title = element_text(size = 12, face = "bold"),
    legend.position = "top",
    legend.title = element_blank(),
    legend.text = element_text(size = 11, face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.title = element_text(hjust = 0.5, size = 14, face = "bold")
  ) +
  
  labs(
    title = "Taxonomic Coverage Analysis: Species vs DNA Sequences",
    x = "Earthworm Family",
    y = "Count"
  )

# Save figure
ggsave(
  "results/Grouped_Taxonomic_Analysis_600DPI.tiff",
  plot = p,
  device = "tiff",
  width = 12,
  height = 7,
  units = "in",
  dpi = 600,
  compression = "lzw"
)