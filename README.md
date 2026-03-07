# Earthworms of India – Taxonomic DNA Barcoding Status

This repository contains the dataset and R scripts used to analyse the
taxonomic diversity and DNA barcoding coverage of earthworm families in India.
The analysis evaluates species richness, availability of DNA sequences,
taxonomic research gaps, and the contribution of Indian and international
sequence records.

The repository provides a fully reproducible workflow that allows users to
generate all figures and analyses used in the study.

---

## Authors

Avnish Kumar
Nalini Tiwari
Praddum Kumar Namdev  
Shweta Yadav

---

## Repository Structure

Earthworms-of-India
│
├── data/
│ └── Earthworm_dataset.csv
│
├── r-scripts/
│ ├── taxonomic_distribution_plot.R
│ ├── taxonomic_coverage_barplot.R
│ ├── source_contribution_analysis.R
│ ├── taxonomic_coverage_efficiency.R
│ ├── pareto_taxonomic_gaps.R
│ └── earthworm_taxonomic_dashboard.R
│
├── results/
│ └── (Generated figures will be saved here)
│
├── run_all_analysis.R
├── requirements.R
├── README.md
└── LICENSE


---

## Dataset

The dataset used in this analysis is located in:
data/Earthworm_dataset.csv


The dataset contains the following fields:

- **Family** – Earthworm taxonomic family  
- **Species** – Number of species recorded in India  
- **Total_DNA** – Total DNA sequences available  
- **Indian_DNA** – DNA sequences obtained from Indian specimens  
- **International_DNA** – DNA sequences obtained from international sources  
- **Gap** – Number of species lacking DNA sequence data  
- **Coverage** – Percentage of species with available DNA sequences  

---

## Reproducible Workflow

To reproduce the full analysis:

### 1 Install required packages

### 2 Run the full analysis pipeline

All figures used in the study will be generated automatically and saved in the **results/** directory.

---

## Figures Generated

The workflow produces the following visualisations:

- Taxonomic distribution of earthworm families in India  
- Comparison of species diversity and available DNA sequences  
- Contribution of Indian vs international DNA sequences  
- Taxonomic DNA coverage efficiency across families  
- Pareto analysis of research gaps in DNA sequencing  
- Comprehensive taxonomic dashboard summarising the dataset  

---

## Data Availability

All datasets and analysis scripts are publicly available in this repository.

---

## License

This repository is distributed under GNU GENERAL PUBLIC LICENSE.
