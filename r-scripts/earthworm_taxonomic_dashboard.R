############################################################
# Earthworm Taxonomic DNA Barcoding Status Dashboard
# Author: Praddum Kumar Namdev
# Description: Multi-panel dashboard summarizing earthworm
# species diversity, DNA coverage, research gaps and
# sequence sources in India
############################################################

library(ggplot2)
library(dplyr)
library(tidyr)
library(patchwork)

# Load dataset
data <- read.csv("data/Earthworm_dataset.csv")

data <- data %>%
  mutate(Coverage = (Total_DNA / Species) * 100)

# PANEL 1 — SUMMARY HEADER
header_info <- paste0(
  "Total Families: 9  |  Total Species in India: 494  |  Total DNA Sequences: 137\n",
  "Indian Specimens: 113 (82.5%)  |  International: 24 (17.5%)  |  Overall Coverage: 27.7%\n",
  "Total Research Gap: 357 Species (72.3%)"
)

p_header <- ggplot() +
  annotate("text", x = 0.5, y = 0.5, label = header_info,
           size = 5.5, fontface = "bold", color = "#1B4F72") +
  theme_void() +
  theme(plot.background =
          element_rect(fill = "#EBF5FB", color = "#1B4F72", linewidth = 1.2))

# PANEL 2 — COVERAGE DISTRIBUTION
dist_data <- data.frame(
  Status = factor(c("High (>50%)","Moderate (25-50%)","Low (<25%)"),
                  levels = c("High (>50%)","Moderate (25-50%)","Low (<25%)")),
  Count = c(2,2,5)
)

p_dist <- ggplot(dist_data, aes(Status, Count, fill = Status)) +
  geom_bar(stat = "identity", color = "black", linewidth = 0.4, width = 0.6) +
  geom_text(aes(label = Count), vjust = -0.5, fontface = "bold") +
  scale_fill_manual(values = c("#27AE60","#F1C40F","#E74C3C")) +
  theme_classic() +
  labs(subtitle = "Coverage Distribution", x = "", y = "No. of Families") +
  theme(legend.position = "none",
        plot.subtitle = element_text(face = "bold"))

# PANEL 3 — TOP RESEARCH GAPS
p_gaps <- data %>%
  arrange(desc(Gap)) %>%
  slice(1:3) %>%
  ggplot(aes(reorder(Family, Gap), Gap, fill = Family)) +
  geom_bar(stat = "identity", color = "black", linewidth = 0.4) +
  coord_flip() +
  scale_fill_brewer(palette = "Reds", direction = -1) +
  theme_classic() +
  labs(subtitle = "Top 3 Research Gaps", x = "", y = "Gap Size") +
  theme(legend.position = "none",
        plot.subtitle = element_text(face = "bold"))

# PANEL 4 — SOURCE PIE
source_data <- data.frame(
  Source = c("Indian Specimens","Other Countries"),
  Value = c(113,24)
)

p_pie <- ggplot(source_data, aes("", Value, fill = Source)) +
  geom_bar(stat = "identity", width = 1, color = "white") +
  coord_polar("y") +
  theme_void() +
  geom_text(aes(label = paste0(round(Value/sum(Value)*100,1),"%")),
            position = position_stack(vjust = 0.5),
            fontface = "bold") +
  labs(subtitle = "Sequence Source Ratio") +
  theme(plot.subtitle = element_text(face = "bold", hjust = 0.5),
        legend.position = "bottom")

# PANEL 5 — PRIORITY FAMILIES
p_critical <- data %>%
  arrange(desc(Species)) %>%
  slice(1:3) %>%
  pivot_longer(cols = c(Species, Gap),
               names_to = "Metric",
               values_to = "Val") %>%
  ggplot(aes(Family, Val, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge",
           color = "black", linewidth = 0.4) +
  geom_text(aes(label = Val),
            position = position_dodge(width = 0.9),
            vjust = -0.5,
            size = 3,
            fontface = "bold") +
  scale_fill_manual(values = c("#E74C3C","#2E86C1"),
                    labels = c("Research Gap","Total Species")) +
  theme_minimal() +
  labs(subtitle = "Critical Priority Families",
       x = "", y = "Count") +
  theme(legend.position = "top",
        legend.title = element_blank(),
        plot.subtitle = element_text(face = "bold"))

# COMBINE PANELS
final_plot <- (p_header) /
  (p_dist | p_gaps | p_pie) /
  (p_critical) +
  plot_layout(heights = c(0.15,0.4,0.45)) +
  plot_annotation(
    title = "INDIAN EARTHWORM TAXONOMIC DNA BARCODING STATUS",
    caption = "Source: Ph.D. Project Analysis 2026"
  )

# Save output
ggsave(
  "results/Earthworm_Taxonomic_Summary_Dashboard.tiff",
  plot = final_plot,
  device = "tiff",
  width = 14,
  height = 11,
  units = "in",
  dpi = 600,
  compression = "lzw"
)