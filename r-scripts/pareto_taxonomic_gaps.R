############################################################
# Pareto Analysis of Earthworm Taxonomic Research Gaps
# Author: Praddum Kumar Namdev
# Description: Pareto chart showing species lacking DNA
# sequence data across earthworm families in India
############################################################

# Load libraries
library(ggplot2)
library(dplyr)

# Load dataset
data <- read.csv("data/Earthworm_dataset.csv")

# Prepare gap dataset
gap_data <- data %>%
  select(Family, Gap) %>%
  arrange(desc(Gap)) %>%
  mutate(
    Family = factor(Family, levels = Family),
    cum_gap = cumsum(Gap),
    cum_perc = (cum_gap / sum(Gap)) * 100
  )

# Scaling factor for dual axis
scale_factor <- max(gap_data$Gap) / 100

# Generate Pareto plot
p <- ggplot(gap_data, aes(x = Family)) +
  
  geom_bar(aes(y = Gap),
           stat = "identity",
           fill = "#7FB3D5",
           color = "black",
           linewidth = 0.3) +
  
  geom_text(aes(y = Gap, label = Gap),
            vjust = -0.5,
            size = 3.5,
            fontface = "bold") +
  
  geom_line(aes(y = cum_perc * scale_factor, group = 1),
            color = "#C0392B",
            linewidth = 1) +
  
  geom_point(aes(y = cum_perc * scale_factor),
             color = "#C0392B",
             size = 2.5,
             shape = 18) +
  
  geom_text(aes(y = cum_perc * scale_factor,
                label = paste0(round(cum_perc,1), "%")),
            vjust = -1,
            color = "#C0392B",
            size = 3,
            fontface = "bold") +
  
  scale_y_continuous(
    name = "Absolute Gap (Species without DNA)",
    sec.axis = sec_axis(~ . / scale_factor,
                        name = "Cumulative Percentage (%)"),
    expand = expansion(mult = c(0,0.2))
  ) +
  
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45,
                               hjust = 1,
                               size = 11,
                               face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold"),
    axis.title.y.right = element_text(size = 12,
                                      face = "bold",
                                      color = "#C0392B"),
    plot.title = element_text(hjust = 0.5,
                              size = 14,
                              face = "bold")
  ) +
  
  labs(
    title = "Pareto Analysis of Earthworm Taxonomic Research Gaps in India",
    x = "Earthworm Family"
  )

# Save figure
ggsave(
  "results/Pareto_Taxonomic_Gaps_600DPI.tiff",
  plot = p,
  device = "tiff",
  width = 12,
  height = 8,
  units = "in",
  dpi = 600,
  compression = "lzw"
)