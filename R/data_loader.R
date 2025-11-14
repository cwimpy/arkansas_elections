# Data Loading and Processing Functions for Arkansas Election Data
# This script contains helper functions for loading and processing election data

library(tidyverse)
library(readxl)

#' Load EAC EAVS Data
#'
#' @param file_path Path to the EAC EAVS data file
#' @param year Election year
#' @return A tibble with processed election data
load_eavs_data <- function(file_path, year = NULL) {

  if (!file.exists(file_path)) {
    warning("Data file not found: ", file_path)
    return(NULL)
  }

  # Check file type and load accordingly
  if (grepl("\\.csv$", file_path, ignore.case = TRUE)) {
    data <- read_csv(file_path, show_col_types = FALSE)
  } else if (grepl("\\.xlsx?$", file_path, ignore.case = TRUE)) {
    data <- read_excel(file_path)
  } else {
    stop("Unsupported file format. Please provide CSV or Excel file.")
  }

  # Add year if provided
  if (!is.null(year)) {
    data <- data %>% mutate(year = year)
  }

  return(data)
}

#' Filter data for Arkansas counties only
#'
#' @param data Election data tibble
#' @return Filtered tibble with only Arkansas data
filter_arkansas <- function(data) {

  # Common column names for state identification
  state_cols <- c("state", "State", "STATE", "state_name", "State_Name")

  state_col <- intersect(names(data), state_cols)[1]

  if (is.na(state_col)) {
    warning("No state column found. Returning all data.")
    return(data)
  }

  data %>%
    filter(
      str_detect(!!sym(state_col), regex("arkansas|AR", ignore_case = TRUE))
    )
}

#' Get Arkansas county names
#'
#' @return Vector of Arkansas county names
get_arkansas_counties <- function() {
  c(
    "Arkansas", "Ashley", "Baxter", "Benton", "Boone", "Bradley", "Calhoun",
    "Carroll", "Chicot", "Clark", "Clay", "Cleburne", "Cleveland", "Columbia",
    "Conway", "Craighead", "Crawford", "Crittenden", "Cross", "Dallas",
    "Desha", "Drew", "Faulkner", "Franklin", "Fulton", "Garland", "Grant",
    "Greene", "Hempstead", "Hot Spring", "Howard", "Independence", "Izard",
    "Jackson", "Jefferson", "Johnson", "Lafayette", "Lawrence", "Lee",
    "Lincoln", "Little River", "Logan", "Lonoke", "Madison", "Marion",
    "Miller", "Mississippi", "Monroe", "Montgomery", "Nevada", "Newton",
    "Ouachita", "Perry", "Phillips", "Pike", "Poinsett", "Polk", "Pope",
    "Prairie", "Pulaski", "Randolph", "Saline", "Scott", "Searcy", "Sebastian",
    "Sevier", "Sharp", "St. Francis", "Stone", "Union", "Van Buren",
    "Washington", "White", "Woodruff", "Yell"
  )
}

#' Clean and standardize county names
#'
#' @param data Election data tibble
#' @param county_col Name of the county column
#' @return Tibble with standardized county names
clean_county_names <- function(data, county_col = "county") {

  if (!county_col %in% names(data)) {
    warning("County column not found: ", county_col)
    return(data)
  }

  data %>%
    mutate(
      !!sym(county_col) := str_to_title(!!sym(county_col)),
      !!sym(county_col) := str_trim(!!sym(county_col)),
      !!sym(county_col) := str_remove(!!sym(county_col), " County$")
    )
}

#' Calculate turnout rate
#'
#' @param votes_cast Number of votes cast
#' @param registered Number of registered voters
#' @return Turnout rate as percentage
calculate_turnout_rate <- function(votes_cast, registered) {
  round((votes_cast / registered) * 100, 2)
}

#' Load all available election data
#'
#' @param data_dir Directory containing election data files
#' @return Combined tibble of all election data
load_all_election_data <- function(data_dir = "data/raw") {

  if (!dir.exists(data_dir)) {
    warning("Data directory not found: ", data_dir)
    return(tibble())
  }

  # Find all CSV and Excel files
  files <- list.files(
    data_dir,
    pattern = "\\.(csv|xlsx?)$",
    full.names = TRUE,
    ignore.case = TRUE
  )

  if (length(files) == 0) {
    warning("No data files found in: ", data_dir)
    return(tibble())
  }

  # Load and combine all files
  all_data <- map_dfr(files, function(file) {
    tryCatch(
      {
        message("Loading: ", basename(file))
        load_eavs_data(file)
      },
      error = function(e) {
        warning("Error loading ", basename(file), ": ", e$message)
        return(tibble())
      }
    )
  })

  return(all_data)
}

#' Generate summary statistics for counties
#'
#' @param data Election data tibble
#' @return Summary statistics tibble
generate_county_summary <- function(data) {

  data %>%
    group_by(county) %>%
    summarise(
      total_registered = sum(registered_voters, na.rm = TRUE),
      total_votes = sum(votes_cast, na.rm = TRUE),
      avg_turnout_rate = mean(turnout_rate, na.rm = TRUE),
      num_elections = n(),
      .groups = "drop"
    ) %>%
    arrange(desc(total_registered))
}
