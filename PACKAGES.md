# Required R Packages

This document lists all R packages required for the Arkansas Election Data Dashboard.

## Installation

Run the following command in R to install all required packages:

```r
install.packages(c(
  "shiny",
  "shinydashboard",
  "tidyverse",
  "leaflet",
  "plotly",
  "DT",
  "sf",
  "readxl",
  "writexl"
))
```

## Package Descriptions

### Core Shiny Packages

- **shiny** (>= 1.7.0): Web application framework for R
- **shinydashboard** (>= 0.7.2): Dashboard framework for Shiny

### Data Manipulation

- **tidyverse** (>= 2.0.0): Collection of data science packages
  - dplyr: Data manipulation
  - ggplot2: Data visualization
  - tidyr: Data tidying
  - readr: Reading data files
  - purrr: Functional programming
  - stringr: String manipulation
  - forcats: Factor handling
  - tibble: Modern data frames

### Visualization

- **plotly** (>= 4.10.0): Interactive web-based charts
- **leaflet** (>= 2.1.0): Interactive maps
- **DT** (>= 0.20.0): Interactive data tables

### Geospatial

- **sf** (>= 1.0.0): Simple features for spatial data

### Data Import/Export

- **readxl** (>= 1.4.0): Read Excel files
- **writexl** (>= 1.4.0): Write Excel files

## Optional Packages

These packages can enhance functionality:

```r
install.packages(c(
  "tigris",      # Download census geographic shapefiles
  "tidycensus",  # Access US Census data
  "httr",        # HTTP requests for API data
  "jsonlite",    # JSON parsing
  "lubridate"    # Date/time manipulation
))
```

## System Dependencies

Some packages may require system libraries:

### Ubuntu/Debian
```bash
sudo apt-get install -y \
  libcurl4-openssl-dev \
  libssl-dev \
  libxml2-dev \
  libgdal-dev \
  libudunits2-dev \
  libproj-dev
```

### macOS
```bash
brew install gdal proj
```

## Version Checking

To check installed package versions:

```r
installed.packages()[c("shiny", "tidyverse", "leaflet", "plotly"), "Version"]
```

## Troubleshooting

If you encounter installation errors:

1. Update R to the latest version
2. Update all packages: `update.packages(ask = FALSE)`
3. Check system dependencies are installed
4. Consult package documentation on CRAN
