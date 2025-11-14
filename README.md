# Arkansas Election Data Dashboard

An interactive R Shiny dashboard for visualizing and analyzing election data for Arkansas counties.

## Overview

This dashboard provides comprehensive election data analysis for all 75 Arkansas counties, utilizing data from the U.S. Election Assistance Commission (EAC) Election Administration and Voting Survey (EAVS) and other sources.

## Features

- **Interactive County Map**: Visualize election metrics across Arkansas counties
- **Voter Registration Statistics**: Track registered voters by county and year
- **Turnout Analysis**: Analyze voter turnout rates and trends
- **Historical Trends**: View election data trends over multiple years
- **Data Explorer**: Browse and filter raw election data
- **Data Export**: Download data in CSV or Excel format

## Installation

### Prerequisites

- R (>= 4.0.0)
- RStudio (recommended)

### Required R Packages

Install the required packages by running:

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

### Clone the Repository

```bash
git clone <repository-url>
cd arkansas_elections
```

## Running the Dashboard

### Option 1: RStudio
1. Open `app.R` in RStudio
2. Click the "Run App" button

### Option 2: R Console
```r
shiny::runApp()
```

### Option 3: Command Line
```bash
R -e "shiny::runApp()"
```

The dashboard will open in your default web browser at `http://localhost:XXXX`.

## Data Sources

### EAC EAVS Data

The Election Administration and Voting Survey (EAVS) is conducted by the U.S. Election Assistance Commission and provides comprehensive data on:
- Voter registration
- Military and overseas voting
- Provisional voting
- Poll workers and polling places
- Election technology

To add EAC EAVS data:
1. Download data from [EAC website](https://www.eac.gov/research-and-data/datasets-codebooks-and-surveys)
2. Place files in `data/raw/` directory
3. The dashboard will automatically load and process the data

### Additional Data Sources

- Arkansas Secretary of State Election Results
- County-level demographic data
- Historical election records

## Project Structure

```
arkansas_elections/
├── app.R                 # Main Shiny application
├── R/
│   └── data_loader.R    # Data loading and processing functions
├── data/
│   ├── raw/             # Raw data files (EAC EAVS, etc.)
│   └── processed/       # Processed data files
├── www/                 # Static assets (images, CSS, JS)
└── README.md            # This file
```

## Usage

### Filtering Data

Use the sidebar controls to filter data:
- **Election Year**: Select specific election year
- **County**: Filter by specific county or view all counties

### Navigation

- **Overview**: Summary statistics and key metrics
- **County Map**: Interactive map of Arkansas counties
- **Data Explorer**: Detailed data table with search and filtering
- **Trends**: Historical trends and time-series analysis
- **About**: Information about the dashboard and data sources

### Exporting Data

Navigate to the "Data Explorer" tab and use the download buttons to export data in CSV or Excel format.

## Development

### Adding New Data

1. Place data files in `data/raw/`
2. Update `R/data_loader.R` if custom processing is needed
3. Modify `app.R` to incorporate new data fields

### Customizing Visualizations

Edit the plotting functions in `app.R`:
- `renderPlotly()` for interactive charts
- `renderLeaflet()` for maps
- `renderDT()` for data tables

## Contributing

Contributions are welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Submit a pull request

## License

[Specify your license here]

## Contact

For questions or feedback, please contact the project maintainers.

## Acknowledgments

- U.S. Election Assistance Commission for EAVS data
- Arkansas Secretary of State for state election data
- R Shiny and associated package developers
