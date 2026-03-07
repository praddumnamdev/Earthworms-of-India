############################################################
# Package Requirements for Earthworms of India Analysis
# Author: Avnish, Nalini, Praddum Kumar Namdev, Shweta Yadav
############################################################

# List of required packages
required_packages <- c(
  "ggplot2",
  "dplyr",
  "tidyr",
  "ggrepel",
  "RColorBrewer",
  "patchwork"
)

# Check installed packages
installed_packages <- rownames(installed.packages())

# Install missing packages
for(pkg in required_packages){
  
  if(!(pkg %in% installed_packages)){
    
    install.packages(pkg, dependencies = TRUE)
    
  }
}

# Load packages
lapply(required_packages, library, character.only = TRUE)

cat("All required packages are installed and loaded successfully.\n")
