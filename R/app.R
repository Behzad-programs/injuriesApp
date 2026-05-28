#' Launch the injuries Shiny app
#'
#' @return A Shiny app object
#' @export
injuriesApp <- function() {
  ui <- shiny::fluidPage(
    shiny::tabsetPanel(
      shiny::tabPanel(
        "Injuries Variables",
        shiny::selectInput("variable", "Variable", choices = names(injuries)),
        shiny::verbatimTextOutput("summary"),
        shiny::plotOutput("plot")
      ),
      shiny::tabPanel(
        "Injuries Location",
        shiny::selectInput(
          "location",
          "Location",
          choices = levels(as.factor(injuries$location))
        ),
        shiny::verbatimTextOutput("Narratives")
      )
    )
  )

  server <- function(input, output, session) {
    output$summary <- shiny::renderPrint({
      summary(injuries[[input$variable]])
    })

    output$plot <- shiny::renderPlot({
      x <- injuries[[input$variable]]

      if (is.numeric(x)) {
        boxplot(x)
      } else {
        pie(table(x))
      }
    })

    output$Narratives <- shiny::renderPrint({
      injuries$narrative[injuries$location == input$location]
    })
  }

  shiny::shinyApp(ui, server)
}
