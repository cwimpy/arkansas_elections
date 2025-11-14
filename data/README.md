# Election Data Directory

This directory contains election data for Arkansas counties.

## Directory Structure

```
data/
├── raw/          # Raw, unprocessed data files
├── processed/    # Cleaned and processed data files
└── README.md     # This file
```

## Data Sources

### 1. EAC EAVS (Election Administration and Voting Survey)

The U.S. Election Assistance Commission conducts the EAVS survey every two years.

**Download Instructions:**

1. Visit the EAC website: https://www.eac.gov/research-and-data/datasets-codebooks-and-surveys
2. Navigate to the EAVS section
3. Download data for desired election years (2016, 2018, 2020, 2022, 2024)
4. Save files to `data/raw/` directory

**Data Available:**
- Section A: Registration and Participation
- Section B: UOCAVA Voters (Military and Overseas)
- Section C: Provisional Voting
- Section D: Poll Workers and Polling Places
- Section E: Voting Equipment

**File Format:** Excel (.xlsx) or CSV (.csv)

**Example file names:**
- `2024_EAVS_Section_A.xlsx`
- `2022_EAVS_Section_A.csv`

### 2. Arkansas Secretary of State

**Website:** https://www.sos.arkansas.gov/elections

**Data Available:**
- Election results by county
- Voter registration statistics
- Candidate information
- Ballot measures

**Download Instructions:**
1. Visit the Secretary of State Elections page
2. Navigate to "Election Results" or "Voter Registration"
3. Download county-level data
4. Save to `data/raw/` directory

### 3. U.S. Census Bureau

**Demographic Data:**
- County population
- Age demographics
- Race/ethnicity
- Income levels

**Download via R:**
```r
library(tidycensus)
library(tigris)

# Get Arkansas counties shapefile
ar_counties <- counties(state = "AR", cb = TRUE, year = 2020)

# Save for use in dashboard
st_write(ar_counties, "data/processed/ar_counties.geojson")
```

## Data Processing Workflow

1. **Download** raw data files
2. **Place** files in `data/raw/`
3. **Run** processing scripts in `R/data_loader.R`
4. **Processed** data saved to `data/processed/`

## Data File Naming Convention

Use consistent naming for easy identification:

```
{year}_{source}_{description}.{ext}

Examples:
- 2024_EAVS_RegistrationAndParticipation.xlsx
- 2022_Arkansas_SOS_CountyResults.csv
- 2020_Census_CountyDemographics.csv
```

## Required Data Fields

For the dashboard to work properly, ensure your data includes:

### Minimum Required Fields:
- `county` or `County`: County name
- `year` or `Year`: Election year
- `registered_voters`: Number of registered voters
- `votes_cast` or `ballots_cast`: Total votes/ballots cast

### Optional but Recommended:
- `election_type`: Primary, General, Special
- `election_date`: Date of election
- `active_voters`: Active registered voters
- `inactive_voters`: Inactive registered voters
- `polling_places`: Number of polling locations
- `early_voting_sites`: Number of early voting locations
- `absentee_ballots`: Absentee/mail ballots cast
- `provisional_ballots`: Provisional ballots cast

## Data Quality Checks

Before using data in the dashboard:

1. **Check county names** match Arkansas counties (75 total)
2. **Verify data types** (numeric fields are numeric, dates are dates)
3. **Look for missing values** (NA or blank cells)
4. **Check for duplicates** (same county/year combinations)
5. **Validate ranges** (turnout rate between 0-100%)

## Sample Data Template

A sample CSV template is provided below:

```csv
county,year,election_type,registered_voters,votes_cast,polling_places
Pulaski,2024,General,250000,180000,45
Benton,2024,General,180000,140000,32
Washington,2024,General,150000,110000,28
```

## Troubleshooting

### Data not loading?
1. Check file is in `data/raw/` directory
2. Verify file extension is .csv or .xlsx
3. Check column names match expected format
4. Review R console for error messages

### Wrong data displayed?
1. Check year filter in dashboard sidebar
2. Verify data file has correct year column
3. Review data processing in `R/data_loader.R`

## Updates and Maintenance

- Update data files after each election
- Archive old data files with date stamps
- Document any data cleaning or transformations
- Keep this README updated with new data sources

## Contact

For questions about data sources or formatting, contact the project maintainers.
