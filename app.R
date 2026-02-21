library(shiny)
library(ggplot2)

# load dataset
data(iris)

# ui
ui <- fluidPage(
  titlePanel("Iris Dataset Explorer"),

  sidebarLayout(
    sidebarPanel(
      selectInput(
        "species",
        "Select species:",
        choices = unique(iris$Species),
        selected = unique(iris$Species),
        multiple = TRUE
      ),
      selectInput(
        "xvar",
        "X variable:",
        choices = names(iris)[1:4]
      ),
      selectInput(
        "yvar",
        "Y variable:",
        choices = names(iris)[1:4],
        selected = names(iris)[2]
      )
    ),

    mainPanel(
      plotOutput("scatterPlot"),
      tableOutput("dataTable")
    )
  )
)

# server
server <- function(input, output) {

  filtered_data <- reactive({
    iris[iris$Species %in% input$species, ]
  })

  output$scatterPlot <- renderPlot({
    ggplot(filtered_data(), aes_string(x = input$xvar, y = input$yvar, color = "Species")) +
      geom_point(size = 3) + theme_minimal()
  })

  output$dataTable <- renderTable({
    filtered_data()
  })
}

shinyApp(ui, server)