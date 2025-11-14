# Arkansas Election Data Dashboard
# A Shiny application for visualizing Arkansas county election data from EAC EAVS

library(shiny)
library(shinydashboard)
library(tidyverse)
library(leaflet)
library(plotly)
library(DT)
library(sf)

# Source helper functions
source("R/data_loader.R", local = TRUE)

# UI Definition
ui <- dashboardPage(
  skin = "blue",

  # Header
  dashboardHeader(title = "Arkansas Election Data Dashboard"),

  # Sidebar
  dashboardSidebar(
    sidebarMenu(
      menuItem("Overview", tabName = "overview", icon = icon("dashboard")),
      menuItem("County Map", tabName = "map", icon = icon("map")),
      menuItem("Data Explorer", tabName = "data", icon = icon("table")),
      menuItem("Trends", tabName = "trends", icon = icon("chart-line")),
      menuItem("About", tabName = "about", icon = icon("info-circle"))
    ),

    hr(),

    # Filters
    selectInput(
      "year_filter",
      "Election Year:",
      choices = c("2024", "2022", "2020", "2018", "2016"),
      selected = "2024",
      multiple = FALSE
    ),

    selectInput(
      "county_filter",
      "County:",
      choices = c("All Counties" = "all"),
      selected = "all",
      multiple = FALSE
    )
  ),

  # Body
  dashboardBody(
    tabItems(
      # Overview Tab
      tabItem(
        tabName = "overview",
        fluidRow(
          valueBoxOutput("total_registered", width = 3),
          valueBoxOutput("total_turnout", width = 3),
          valueBoxOutput("num_counties", width = 3),
          valueBoxOutput("avg_turnout_rate", width = 3)
        ),
        fluidRow(
          box(
            title = "Voter Registration by County",
            status = "primary",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("registration_chart", height = 300)
          ),
          box(
            title = "Turnout Rate by County",
            status = "success",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("turnout_chart", height = 300)
          )
        ),
        fluidRow(
          box(
            title = "Top 10 Counties by Registration",
            status = "info",
            solidHeader = TRUE,
            width = 12,
            DTOutput("top_counties_table")
          )
        )
      ),

      # County Map Tab
      tabItem(
        tabName = "map",
        fluidRow(
          box(
            title = "Arkansas Counties Election Map",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            height = 600,
            leafletOutput("county_map", height = 550)
          )
        ),
        fluidRow(
          box(
            title = "Map Controls",
            width = 12,
            radioButtons(
              "map_metric",
              "Display Metric:",
              choices = c(
                "Voter Registration" = "registration",
                "Turnout Rate" = "turnout",
                "Total Votes Cast" = "votes"
              ),
              selected = "registration",
              inline = TRUE
            )
          )
        )
      ),

      # Data Explorer Tab
      tabItem(
        tabName = "data",
        fluidRow(
          box(
            title = "Election Data Table",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            DTOutput("data_table")
          )
        ),
        fluidRow(
          box(
            title = "Download Data",
            width = 12,
            downloadButton("download_csv", "Download as CSV"),
            downloadButton("download_excel", "Download as Excel")
          )
        )
      ),

      # Trends Tab
      tabItem(
        tabName = "trends",
        fluidRow(
          box(
            title = "Voter Registration Trends",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("registration_trends", height = 400)
          )
        ),
        fluidRow(
          box(
            title = "Turnout Trends",
            status = "success",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("turnout_trends", height = 400)
          )
        )
      ),

      # About Tab
      tabItem(
        tabName = "about",
        fluidRow(
          box(
            title = "About This Dashboard",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            h3("Arkansas Election Data Dashboard"),
            p("This interactive dashboard provides comprehensive election data analysis for Arkansas counties."),
            h4("Data Sources"),
            tags$ul(
              tags$li("U.S. Election Assistance Commission (EAC) Election Administration and Voting Survey (EAVS)"),
              tags$li("Arkansas Secretary of State Election Data"),
              tags$li("Additional county-level demographic and voting data")
            ),
            h4("Features"),
            tags$ul(
              tags$li("Interactive county maps showing election metrics"),
              tags$li("Voter registration and turnout statistics"),
              tags$li("Historical trends analysis"),
              tags$li("Data export capabilities")
            ),
            h4("Contact"),
            p("For questions or feedback, please contact the project maintainers.")
          )
        )
      )
    )
  )
)

# Server Logic
server <- function(input, output, session) {

  # Placeholder data (will be replaced with actual data loading)
  sample_data <- reactive({
    # This is sample data - will be replaced with actual EAC EAVS data
    tibble(
      county = c("Pulaski", "Benton", "Washington", "Sebastian", "Faulkner"),
      registered_voters = c(250000, 180000, 150000, 90000, 85000),
      votes_cast = c(180000, 140000, 110000, 65000, 62000),
      turnout_rate = round((votes_cast / registered_voters) * 100, 1),
      year = 2024
    )
  })

  # Value Boxes
  output$total_registered <- renderValueBox({
    total <- sum(sample_data()$registered_voters, na.rm = TRUE)
    valueBox(
      format(total, big.mark = ","),
      "Total Registered Voters",
      icon = icon("users"),
      color = "blue"
    )
  })

  output$total_turnout <- renderValueBox({
    total <- sum(sample_data()$votes_cast, na.rm = TRUE)
    valueBox(
      format(total, big.mark = ","),
      "Total Votes Cast",
      icon = icon("vote-yea"),
      color = "green"
    )
  })

  output$num_counties <- renderValueBox({
    valueBox(
      75,  # Arkansas has 75 counties
      "Counties",
      icon = icon("map-marker-alt"),
      color = "yellow"
    )
  })

  output$avg_turnout_rate <- renderValueBox({
    avg_rate <- mean(sample_data()$turnout_rate, na.rm = TRUE)
    valueBox(
      paste0(round(avg_rate, 1), "%"),
      "Average Turnout Rate",
      icon = icon("percent"),
      color = "red"
    )
  })

  # Charts
  output$registration_chart <- renderPlotly({
    plot_ly(
      sample_data(),
      x = ~county,
      y = ~registered_voters,
      type = "bar",
      marker = list(color = "#3c8dbc")
    ) %>%
      layout(
        xaxis = list(title = "County"),
        yaxis = list(title = "Registered Voters"),
        margin = list(b = 100)
      )
  })

  output$turnout_chart <- renderPlotly({
    plot_ly(
      sample_data(),
      x = ~county,
      y = ~turnout_rate,
      type = "bar",
      marker = list(color = "#00a65a")
    ) %>%
      layout(
        xaxis = list(title = "County"),
        yaxis = list(title = "Turnout Rate (%)"),
        margin = list(b = 100)
      )
  })

  # Tables
  output$top_counties_table <- renderDT({
    sample_data() %>%
      arrange(desc(registered_voters)) %>%
      select(
        County = county,
        `Registered Voters` = registered_voters,
        `Votes Cast` = votes_cast,
        `Turnout Rate (%)` = turnout_rate
      ) %>%
      datatable(
        options = list(pageLength = 10, dom = 'tip'),
        rownames = FALSE
      )
  })

  output$data_table <- renderDT({
    sample_data() %>%
      datatable(
        options = list(pageLength = 25, scrollX = TRUE),
        rownames = FALSE,
        filter = "top"
      )
  })

  # Map
  output$county_map <- renderLeaflet({
    leaflet() %>%
      addTiles() %>%
      setView(lng = -92.3809, lat = 34.7465, zoom = 7) %>%
      addMarkers(
        lng = -92.2896, lat = 34.7465,
        popup = "Little Rock, AR"
      )
  })

  # Trends
  output$registration_trends <- renderPlotly({
    plot_ly(
      type = "scatter",
      mode = "lines+markers"
    ) %>%
      layout(
        title = "Voter Registration Trends Over Time",
        xaxis = list(title = "Year"),
        yaxis = list(title = "Registered Voters")
      )
  })

  output$turnout_trends <- renderPlotly({
    plot_ly(
      type = "scatter",
      mode = "lines+markers"
    ) %>%
      layout(
        title = "Voter Turnout Trends Over Time",
        xaxis = list(title = "Year"),
        yaxis = list(title = "Turnout Rate (%)")
      )
  })

  # Download Handlers
  output$download_csv <- downloadHandler(
    filename = function() {
      paste0("arkansas_election_data_", Sys.Date(), ".csv")
    },
    content = function(file) {
      write_csv(sample_data(), file)
    }
  )

  output$download_excel <- downloadHandler(
    filename = function() {
      paste0("arkansas_election_data_", Sys.Date(), ".xlsx")
    },
    content = function(file) {
      writexl::write_xlsx(sample_data(), file)
    }
  )
}

# Run the application
shinyApp(ui = ui, server = server)
