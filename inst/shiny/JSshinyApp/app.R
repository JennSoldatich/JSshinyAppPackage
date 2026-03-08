library(shiny)

ui <- fluidPage(
  titlePanel("JennS Iris k-means clustering"),
  sidebarLayout(
    sidebarPanel(
      selectInput("xcol", "X Variable", names(iris)),
      selectInput("ycol", "Y Variable", names(iris), selected = names(iris)[2]),
      numericInput("clusters", "Number of clusters", 3, min = 1, max = 9)
    ),
    mainPanel(
      plotOutput("plot1")
    )
  )
)

server <- function(input, output, session) {
  output$plot1 <- renderPlot({
    plot(
      iris[, c(input$xcol, input$ycol)],
      col = kmeans(iris[, c(input$xcol, input$ycol)], input$clusters)$cluster,
      pch = 20,
      cex = 3
    )
  })
}

shinyApp(ui = ui, server = server)
