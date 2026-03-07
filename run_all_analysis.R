############################################################
# Master Workflow Script
# Earthworms of India – Reproducible Analysis Pipeline
# Author: Praddum Kumar Namdev
############################################################

# 1. Install required packages if missing
required_packages <- c(
  "ggplot2",
  "dplyr",
  "tidyr",
  "ggrepel",
  "RColorBrewer",
  "patchwork"
)

installed <- rownames(installed.packages())

for(pkg in required_packages){
  if(!pkg %in% installed){
    install.packages(pkg)
  }
}

# 2. Load packages
library(ggplot2)
library(dplyr)
library(tidyr)
library(ggrepel)
library(RColorBrewer)
library(patchwork)

# 3. Create results directory if it does not exist
if(!dir.exists("results")){
  dir.create("results")
}

cat("Running Earthworm Taxonomic Analysis Workflow...\n")

# 4. Run analysis scripts

source("r-scripts/taxonomic_distribution_plot.R")
cat("✓ Taxonomic distribution plot generated\n")

source("r-scripts/taxonomic_coverage_barplot.R")
cat("✓ Coverage analysis plot generated\n")

source("r-scripts/source_contribution_analysis.R")
cat("✓ Source contribution plot generated\n")

source("r-scripts/taxonomic_coverage_efficiency.R")
cat("✓ Coverage efficiency plot generated\n")

source("r-scripts/pareto_taxonomic_gaps.R")
cat("✓ Pareto analysis plot generated\n")

source("r-scripts/earthworm_taxonomic_dashboard.R")
cat("✓ Summary dashboard generated\n")

cat("All analyses completed successfully.\n")
cat("Figures saved in the 'results' folder.\n")