# .Rprofile for Arkansas Election Dashboard
# This file is executed when R starts in this project directory

# Set CRAN mirror
options(repos = c(CRAN = "https://cloud.r-project.org/"))

# Set default number of digits
options(digits = 4)

# Improve display of tibbles
options(
  tibble.print_max = 50,
  tibble.print_min = 10
)

# Disable scientific notation
options(scipen = 999)

# Set timezone
Sys.setenv(TZ = "America/Chicago")  # Arkansas is in Central Time

# Welcome message
if (interactive()) {
  cat("\n")
  cat("==================================================\n")
  cat("  Arkansas Election Data Dashboard\n")
  cat("==================================================\n")
  cat("\n")
  cat("Run shiny::runApp() to start the dashboard\n")
  cat("\n")
}

# Helper function to check and install required packages
check_packages <- function() {
  required_packages <- c(
    "shiny",
    "shinydashboard",
    "tidyverse",
    "leaflet",
    "plotly",
    "DT",
    "sf",
    "readxl",
    "writexl",
    "dplyr",
    "ggplot2",
    "purrr",
    "stringr"
  )

  missing_packages <- required_packages[!(required_packages %in% installed.packages()[, "Package"])]

  if (length(missing_packages) > 0) {
    cat("\nMissing packages detected:\n")
    cat(paste("-", missing_packages, collapse = "\n"))
    cat("\n\nInstall with: install.packages(c(", paste0('"', missing_packages, '"', collapse = ", "), "))\n\n")
  } else {
    cat("All required packages are installed!\n")
  }

  invisible(missing_packages)
}
