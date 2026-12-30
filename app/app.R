# PolandSL 1.0 - application allowing a user to query PolandSL 1.0 database
# for the provided vascular plant Latin or Polish scientific names

# ---- Load packages ----
library(shiny)
library(bslib)
library(data.table)
library(readxl)
# library(writexl)
library(DT)
library(stringr)
library(stringi)
library(fuzzyjoin)
library(dplyr)

# ---- Data ----

path_plsl <- file.path("data", "PolandSL-1.0.rds")
path_lookup <- file.path("data", "lookup-PolandSL-1.0.rds")
path_utils <- file.path("utils.R")
path_about <- file.path("about.html")

stopifnot(file.exists(path_plsl), file.exists(path_lookup))

plsl <- readRDS(path_plsl)
lookup_plsl <- readRDS(path_lookup)

# matching function source
source(path_utils)

preset_names <- lookup_plsl$name
preset_columns <- colnames(plsl)
default_columns <- head(preset_columns, 3)

# ---- UI ----
ui <- page_navbar(
  title = "PolandSL 1.0",
  theme = bs_theme(preset = "minty", primary = "#8A9A5B"),
  lang = "en",

  download_handler_js <- tags$script(HTML("
  Shiny.addCustomMessageHandler('download_csv', function(msg) {
    const blob = new Blob([msg.csv], { type: 'text/csv;charset=utf-8;' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = msg.filename || 'results.csv';
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    URL.revokeObjectURL(url);
  });
")),
  
  # Search Panel
  nav_panel(
    title = "Search taxa",
    layout_sidebar(
      sidebar = sidebar(
        title = "Choose input method",
        width = 350,
        helpText(
          "Search vascular plant taxa.",
          "Input short names (e.g. Abies alba), full names (e.g. Abies alba Mill.) or Polish common names (e.g. Jodła pospolita)."
        ),
        # Choose input source between selectizing and uploading a file
        radioButtons(
          inputId = "input_source",
          label = "Input source",
          choices = c(
            "Select names from list" = "names",
            "Upload a file with a column of plant names (.csv / .xlsx)" = "file"
          ),
          selected = "names"
        ),
        conditionalPanel(
          condition = "input.input_source === 'names'",
          selectizeInput(
            inputId = "names",
            label = NULL,
            choices = NULL,
            multiple = TRUE,
            options = list(
              create = TRUE,
              placeholder = "Start typing a taxon name...",
              plugins = list("remove_button")
            )
          )
        ),
        conditionalPanel(
          condition = "input.input_source === 'file'",
          fileInput(
            inputId = "input_table",
            label = "Import a file containing taxon names in a first column. The column MUST be named",
            accept = c(".csv", ".xlsx"),
            buttonLabel = "Select a file...",
            placeholder = "No file imported"
          ),
        ),
        # Choose columns to include in output
        selectizeInput(
          inputId = "columns",
          label = "Choose the information you want to obtain (find detailed description on 'About' page)",
          choices = preset_columns,
          selected = default_columns,
          multiple = TRUE,
          options = list(plugins = list("remove_button"))
        ),

        input_task_button(
          id = "search",
          label = "Search",
          label_busy = "Processing..."
        )
      ),

      # Card with search results
      card(
        full_screen = TRUE,
        card_header(
          class = "d-flex justify-content-between align-items-center flex-wrap gap-2",
          span("Search results"),
          popover(
            actionButton(
              inputId = "open_download",
              label = "Download",
              icon = icon("download"),
              class = "btn-sm btn-outline-primary"
            ),
            title = "Export search results",

            # NO XLSX OUTPUT ------------
            radioButtons(
                inputId = "download_sep",
                label = "CSV separator",
                choices = c(
                  "Semicolon (;)" = ";",
                  "Comma (,)" = ","
                ),
                selected = ";",
                inline = TRUE
              ),
            # ----------------------------
            
            # XLSX OUTPUT INCLUDED -----------------------
            # radioButtons(
            #   inputId = "download_format",
            #   label = "Format",
            #   choices = c("CSV" = "csv", "Excel (.xlsx)" = "xlsx"),
            #   selected = "csv",
            #   inline = TRUE
            # ),
            # conditionalPanel(
            #   condition = "input.download_format === 'csv'",
            #   radioButtons(
            #     inputId = "download_sep",
            #     label = "CSV separator",
            #     choices = c(
            #       "Semicolon (;)" = ";",
            #       "Comma (,)" = ","
            #     ),
            #     selected = ";",
            #     inline = TRUE
            #   )
            # ),
            # ------------------------------------
              
            actionButton(
              inputId = "download_results",
              label = "Download file",
              class = "btn-primary w-100 mt-2"
            )
          )
        ),
        DT::DTOutput("output_table")
      )
    )
  ),

  # Second panel
  nav_panel(
    title = "About",
    card(
      includeHTML(path_about)
    )
  )
)

# ---- Server ----
server <- function(input, output, session) {

  # Do not load all names from a list in the same time to prevent overload
  updateSelectizeInput(
  session = session,
  inputId = "names",
  choices = preset_names,
  server = TRUE
  )

  # Deals with input file
  uploaded_names <- reactive({
    file_info <- input$input_table
    req(file_info)

    ext <- tolower(tools::file_ext(file_info$name))
    tbl <- switch(
      ext,
      "csv" = data.table::fread(
        file = file_info$datapath,
        data.table = FALSE,
        sep = "auto",
        fill = TRUE,
        encoding = "UTF-8"
      ),
      "xlsx" = readxl::read_excel(
        path = file_info$datapath,
        sheet = 1
      ),
      {
        showNotification("Allowed extensions: .csv or .xlsx", type = "error")
        req(FALSE)
      }
    )

    # Choose only 1st column as vector
    as.character(tbl[[1]])
  })
  
  results_data <- eventReactive(input$search, {
    req(input$input_source)
    req(exists("lookup_plsl", inherits = TRUE))

    # Deal with chosen output columns
    cols <- input$columns %||% preset_columns
    cols <- intersect(cols, colnames(plsl))
    if (length(cols) == 0) cols <- colnames(plsl)

    # Update query_names var based on the source of input
    query_names <- if (identical(input$input_source, "file")) {
      vals <- uploaded_names()
      req(length(vals) > 0)
      vals
    } else {
      req(length(input$names) > 0)
      input$names
    }

    query_names <- as.character(query_names)
    query_names <- query_names[!is.na(query_names) & nzchar(query_names)]
    req(length(query_names) > 0)

    # Perform matching
    matching_results <- match_function(query_names, lookup_plsl)
      
    # Add required columns
    complete_results <- matching_results |> 
      left_join(
        y = plsl |> 
          mutate(PolandSL_taxonID = as.character(PolandSL_taxonID)) |> 
          select(all_of(unique(c("PolandSL_taxonID", cols)))),
        by = "PolandSL_taxonID"
      )
      
    complete_results

  }, ignoreInit = TRUE)

  output$output_table <- DT::renderDT({
    DT::datatable(
      results_data(),
      rownames = FALSE,
      options = list(
        pageLength = 25,
        scrollX = TRUE
      )
    )
  })

  # SHINYLIVE VERSION ----------------------
  observeEvent(input$download_results, {
  tbl <- results_data()
  req(is.data.frame(tbl), nrow(tbl) > 0)

  sep <- input$download_sep %||% ";"
    
  tmp <- tempfile(fileext = ".csv")
  on.exit(unlink(tmp), add = TRUE)
  
  data.table::fwrite(
    x = tbl,
    file = tmp,
    sep = sep,
    bom = TRUE
  )
  csv_text <- paste(readLines(
    tmp, 
    warn = FALSE, 
    encoding = "UTF-8"
  ), collapse = "\n")
  
  filename <- paste0(Sys.Date(), "-PolandSL-matching-results.csv")
  
  session$sendCustomMessage(
     "download_csv",
     list(filename = filename, csv = csv_text)
   )
  })
}
# --------------------------------------------------------

# NO SHINYLIVE VERSION --------------------------------  
#   output$download_results <- downloadHandler(

#     filename = function() {
#       # ext <- if (identical(input$download_format, "xlsx")) "xlsx" else "csv"
#       # paste0(Sys.Date(), "-PolandSL-matching-results", ".", ext)
#       paste0(Sys.Date(), "-PolandSL-matching-results.csv")
#     },

#     content = function(file) {
#       tbl <- results_data()
#       req(nrow(tbl) > 0)

#       sep <- input$download_sep %||% ";"
#       data.table::fwrite(
#          x = tbl,
#          file = file,
#          sep = sep,
#          bom = TRUE
#        )
#       if (identical(input$download_format, "xlsx")) {
#         writexl::write_xlsx(tbl, path = file)
#       } else {
#         sep <- input$download_sep %||% ";"
#         data.table::fwrite(
#           x = tbl,
#           file = file,
#           sep = sep,
#           bom = TRUE
#         )
#       }
#     }
#   )
# }
# -----------------------------------------------------------

shinyApp(ui, server)
  