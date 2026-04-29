##########################################################
# server_4_data_downloads.R
# Output Review Dashboard
# Original author(s): Ryan Conway
# Original date: 2025-10

# Server Script for creating data downloads
##########################################################

# Filters ----

## Render filters ----
observeEvent(input$data_type_dd, {
  if(isTRUE(input$data_type_dd == "List Size by Age/Sex"))
  {updateSelectizeInput(inputId = "area_type_dd", choices = c("Scotland", "Health Board", "HSCP", "Cluster", "Practice"))
  observeEvent(input$time_period_dd, {
    if(input$time_period_dd == "Annual")
    {observeEvent(input$area_type_dd, {
    if(input$area_type_dd == "Health Board")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(trends_annual_hb_list_sizes$area_name)))
    } else if (input$area_type_dd == "HSCP")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(trends_annual_hscp_list_sizes$area_name)))
    } else if (input$area_type_dd == "Cluster")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(trends_annual_cluster_list_sizes$area_name)))
    } else if (input$area_type_dd == "Practice")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(trends_annual_practice_list_sizes$area_name)))
    }
    })

  } else if (input$data_type_dd == "Quarterly")
  {observeEvent(input$area_type_dd, {
    if(input$area_type_dd == "Health Board")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(trends_quarterly_hb_list_sizes$area_name)))
    } else if (input$area_type_dd == "HSCP")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(trends_quarterly_hscp_list_sizes$area_name)))
    } else if (input$area_type_dd == "Cluster")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(trends_quarterly_cluster_list_sizes$area_name)))
    } else if (input$area_type_dd == "Practice")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(trends_quarterly_practice_list_sizes$area_name)))
    }
  })
  }
  })
  } else if (input$data_type_dd == "List Size by SIMD")
  {updateSelectizeInput(inputId = "area_type_dd", choices = c("Scotland", "Health Board", "HSCP", "Cluster", "Practice"))
    observeEvent(input$area_type_dd, {
      if(input$area_type_dd == "Health Board")
      {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(hb_simd$hb_name)))
      } else if (input$area_type_dd == "HSCP")
      {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(hscp_simd$hscp_name)))
      } else if (input$area_type_dd == "Cluster")
      {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(cluster_simd$cluster)))
      } else if (input$area_type_dd == "Practice")
      {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(practice_simd$practice_code_name)))
      }
    })
  } else if (input$data_type_dd == "List Size by Urban/Rural Classification")
  {updateSelectizeInput(inputId = "area_type_dd", choices = c("Scotland", "Health Board", "HSCP", "Cluster", "Practice"))
  observeEvent(input$area_type_dd, {
    if(input$area_type_dd == "Health Board")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(hb_ur$hb_name)))
    } else if (input$area_type_dd == "HSCP")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(hscp_ur$hscp_name)))
    } else if (input$area_type_dd == "Cluster")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(cluster_ur$cluster)))
    } else if (input$area_type_dd == "Practice")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(practice_ur$practice_code_name)))
    }
  })
  } else if (input$data_type_dd == "Number of Practices")
  {updateSelectizeInput(inputId = "area_type_dd", choices = c("Scotland", "Health Board", "HSCP"))
  observeEvent(input$area_type_dd, {
    if(input$area_type_dd == "Health Board")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(trends_hb_practice_no$area_name)))
    } else if (input$area_type_dd == "HSCP")
    {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(trends_hscp_practice_no$area_name)))
    } 
  })
  } else if (input$data_type_dd == "Care Home")
  {updateSelectizeInput(inputId = "area_type_dd", choices = c("Scotland", "Health Board", "HSCP", "Cluster", "Practice"))
    observeEvent(input$area_type_dd, {
      if(input$area_type_dd == "Health Board")
      {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(ch_trend_hb$area_name)))
      } else if (input$area_type_dd == "HSCP")
      {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(ch_trend_hscp$area_name)))
      } else if (input$area_type_dd == "Cluster")
      {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(ch_trend_cluster$area_name)))
      } else if (input$area_type_dd == "Practice")
      {updateSelectizeInput(inputId = "conditional_filter_1_dd", choices = sort(unique(ch_trend_practice$area_name)))
      }
    })
  }
  
})

## UI Filters ----

output$time_period_dd <- renderUI({
  if(input$data_type_dd != "List Size by Age/Sex")
    shinyjs::delay(0, disable("time_period_dd"))
  selectizeInput(
    "time_period_dd",
    HTML(paste("<b>Time period</b>")),
    choices = c("Annual",
                "Quarterly")
  ) # end of selectizeInput
})

#output$time_period_dd_button <- renderUI({
  #if(input$data_type_dd != "List Size by Age/Sex")
  #  return(NULL)
  #actionButton(
  #  "time_period_info",
  #  label = "",
  #  icon = icon("info"),
  #  class = "down",
  #  style = 'margin-left: -20px;'
  #) # end of actionButton
#})

output$conditional_filter_1_dd <- renderUI({
  if(input$area_type_dd == "Scotland")
    shinyjs::delay(0,disable("conditional_filter_1_dd"))
  selectizeInput(
    "conditional_filter_1_dd",
    HTML(ifelse(input$area_type_dd == "Scotland", 
                paste(""),
                paste(input$area_type_dd))),
    choices = (NULL)  # Will show N/A if filter is bugged
  ) # end of selectizeInput
})

output$conditional_button_1_dd <- renderUI({
  if(input$area_type_dd == "Scotland")
    return(NULL)
  actionButton(
    "area_1_info",
    label = "",
    icon = icon("info"),
    class = "down",
    style = "margin-left: -20px;")
})


# Data Wrangling ----

## List Size by Age/Sex - Annual ----

annual_list_sizes_dd <- reactive({
  if(input$data_type_dd == "List Size by Age/Sex" & input$area_type_dd == "Scotland"){
    
    trends_annual_scotland_list_sizes
    
  } else if (input$data_type_dd == "List Size by Age/Sex" & input$area_type_dd == "Health Board") {
    
    trends_annual_hb_list_sizes <- trends_annual_hb_list_sizes %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } else if (input$data_type_dd == "List Size by Age/Sex" & input$area_type_dd == "HSCP") {
    
    trends_annual_hscp_list_sizes <- trends_annual_hscp_list_sizes %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } else if (input$data_type_dd == "List Size by Age/Sex" & input$area_type_dd == "Cluster") {
    
    trends_annual_cluster_list_sizes <- trends_annual_cluster_list_sizes %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } else if (input$data_type_dd == "List Size by Age/Sex" & input$area_type_dd == "Practice") {
    
    trends_annual_practice_list_sizes <- trends_annual_practice_list_sizes %>%
      filter(area_name == input$conditional_filter_1_dd)
  }
})
## List Size by Age/Sex - Quarterly ----

quarterly_list_sizes_dd <- reactive({
  if(input$data_type_dd == "List Size by Age/Sex" & input$area_type_dd == "Scotland"){
    
    trends_quarterly_scotland_list_sizes <- trends_quarterly_scotland_list_sizes %>%
      bind_rows(scotland_list_sizes_dd %>%
                  mutate(area_name = "Scotland",
                         area = "Scotland"))
    
  } else if (input$data_type_dd == "List Size by Age/Sex" & input$area_type_dd == "Health Board") {
    
    trends_quarterly_hb_list_sizes <- trends_quarterly_hb_list_sizes %>%
      bind_rows(hb_list_sizes_dd %>%
                  mutate(area = "HB",
                         area_name = hb_name) %>%
                  select(-c(hb_code, hb_name))) %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } else if (input$data_type_dd == "List Size by Age/Sex" & input$area_type_dd == "HSCP") {
    
    trends_quarterly_hscp_list_sizes <- trends_quarterly_hscp_list_sizes %>%
      bind_rows(hscp_list_sizes_dd %>%
                  mutate(area = "HSCP",
                         area_name = hscp_name) %>%
                  select(-c(hscp_code, hscp_name))) %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } else if (input$data_type_dd == "List Size by Age/Sex" & input$area_type_dd == "Cluster") {
    
    trends_quarterly_cluster_list_sizes <- trends_quarterly_cluster_list_sizes %>%
      bind_rows(cluster_list_sizes_dd %>%
                  mutate(area = "Cluster",
                         area_name = cluster)) %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } else if (input$data_type_dd == "List Size by Age/Sex" & input$area_type_dd == "Practice") {
    
    trends_quarterly_practice_list_sizes <- trends_quarterly_practice_list_sizes %>%
      bind_rows(practice_list_sizes_dd %>%
                  mutate(area = "Practice",
                         area_name = practice_code_name) %>%
                  select(-practice_code_name, -practice_code)) %>%
      filter(area_name == input$conditional_filter_1_dd)
  }
})

## List Size by SIMD ----

simd_dd <- reactive({
  if(input$data_type_dd == "List Size by SIMD" & input$area_type_dd == "Scotland"){
    
    scotland_simd <- scotland_simd %>%
      mutate(proportion = round(proportion, 2),
             date = ymd(quarter))
    
  } else if (input$data_type_dd == "List Size by SIMD" & input$area_type_dd == "Health Board") {
    
   hb_simd <- hb_simd %>%
      filter(hb_name == input$conditional_filter_1_dd) %>%
     mutate(proportion = round(proportion, 2),
            date = ymd(quarter))
    
  } else if (input$data_type_dd == "List Size by SIMD" & input$area_type_dd == "HSCP") {
    
    hscp_simd <- hscp_simd %>%
      filter(hscp_name == input$conditional_filter_1_dd) %>%
      mutate(proportion = round(proportion, 2),
             date = ymd(quarter))
    
  } else if (input$data_type_dd == "List Size by SIMD" & input$area_type_dd == "Cluster") {
    
    cluster_simd <- cluster_simd %>%
      filter(cluster == input$conditional_filter_1_dd) %>%
      mutate(proportion = round(proportion, 2),
             date = ymd(quarter))
    
  } else if (input$data_type_dd == "List Size by SIMD" & input$area_type_dd == "Practice") {
    
    practice_simd <- practice_simd %>%
      filter(practice_code_name == input$conditional_filter_1_dd) %>%
      mutate(proportion = round(proportion, 2),
             date = ymd(quarter))
  }
})

## Care home ----

ch_dd <- reactive({
  if(input$data_type_dd == "Care Home" & input$area_type_dd == "Scotland"){
    
    ch_trend_scotland
    
  } else if (input$data_type_dd == "Care Home" & input$area_type_dd == "Health Board") {
    
    ch_trend_hb <- ch_trend_hb %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } else if (input$data_type_dd == "Care Home" & input$area_type_dd == "HSCP") {
    
    ch_trend_hscp <- ch_trend_hscp %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } else if (input$data_type_dd == "Care Home" & input$area_type_dd == "Cluster") {
    
    ch_trend_cluster <- ch_trend_cluster %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } else if (input$data_type_dd == "Care Home" & input$area_type_dd == "Practice") {
    
    ch_trend_practice <- ch_trend_practice %>%
      filter(area_name == input$conditional_filter_1_dd)
  }
})


## List Size by Urban/Rural Classification ----

ur_dd <- reactive({
  if(input$data_type_dd == "List Size by Urban/Rural Classification" & input$area_type_dd == "Scotland"){
    
    scotland_ur <- scotland_ur %>%
      mutate(proportion = round(proportion, 2),
             date = ymd(quarter))
    
  } else if (input$data_type_dd == "List Size by Urban/Rural Classification" & input$area_type_dd == "Health Board") {
    
    hb_ur <- hb_ur %>%
      filter(hb_name == input$conditional_filter_1_dd) %>%
      mutate(proportion = round(proportion, 2),
             date = ymd(quarter))
    
  } else if (input$data_type_dd == "List Size by Urban/Rural Classification" & input$area_type_dd == "HSCP") {
    
    hscp_ur <- hscp_ur %>%
      filter(hscp_name == input$conditional_filter_1_dd) %>%
      mutate(proportion = round(proportion, 2),
             date = ymd(quarter))
    
  } else if (input$data_type_dd == "List Size by Urban/Rural Classification" & input$area_type_dd == "Cluster") {
    
    cluster_ur <- cluster_ur %>%
      filter(cluster == input$conditional_filter_1_dd) %>%
      mutate(proportion = round(proportion, 2),
             date = ymd(quarter))
    
  } else if (input$data_type_dd == "List Size by Urban/Rural Classification" & input$area_type_dd == "Practice") {
    
    practice_ur <- practice_ur %>%
      filter(practice_code_name == input$conditional_filter_1_dd) %>%
      mutate(proportion = round(proportion, 2),
             date = ymd(quarter))
  }
})

## Number of Practices ----

practices_dd <- reactive({
  if(isTRUE(input$data_type_dd == "Number of Practices" & input$area_type_dd == "Scotland")){
    
    trends_scotland_practice_no
    
  } else if (input$data_type_dd == "Number of Practices" & input$area_type_dd == "Health Board") {
    
    trends_hb_practice_no <- trends_hb_practice_no %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } else if (input$data_type_dd == "Number of Practices" & input$area_type_dd == "HSCP") {
    
    trends_hscp_practice_no <- trends_hscp_practice_no %>%
      filter(area_name == input$conditional_filter_1_dd)
    
  } 
})


# Download table ----
output$dd_table <- DT::renderDataTable({
  if(isTRUE(input$data_type_dd == "List Size by Age/Sex" & input$time_period_dd == "Annual")) {
    DT::datatable(annual_list_sizes_dd() %>%
                    select(-area) %>%
                    janitor::clean_names(case = "title"), 
                  style = "bootstrap",
                  class = "table-bordered table-condensed",
                  rownames = FALSE,
                  options = list(
                    initComplete = JS(
                      "function(settings, json) {
                $(this.api().table().container()).find('input').css({'width': '115px'});
                }"
                    ), #Javascript to ensure that default filter text is not cut off for some columns
                    pageLength = 20,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  } else if (isTRUE(input$data_type_dd == "List Size by Age/Sex" & input$time_period_dd == "Quarterly")) {
    DT::datatable(quarterly_list_sizes_dd() %>%
                    select(-area) %>%
                    janitor::clean_names(case = "title"),
                  style = "bootstrap",
                  class = "table-bordered table-condensed",
                  rownames = FALSE,
                  options = list(
                    initComplete = JS(
                      "function(settings, json) {
                $(this.api().table().container()).find('input').css({'width': '115px'});
                }"
                    ), #Javascript to ensure that default filter text is not cut off for some columns
                    pageLength = 20,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  } else if (input$data_type_dd == "List Size by SIMD") {
    DT::datatable(simd_dd() %>%
                    janitor::clean_names(case = "title") %>%
                    rename("SIMD" = "Pat Simd2020 Sc Decile"),
                  style = "bootstrap",
                  class = "table-bordered table-condensed",
                  rownames = FALSE,
                  options = list(
                    initComplete = JS(
                      "function(settings, json) {
                $(this.api().table().container()).find('input').css({'width': '115px'});
                }"
                    ), #Javascript to ensure that default filter text is not cut off for some columns
                    pageLength = 20,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  } else if (input$data_type_dd == "List Size by Urban/Rural Classification") {
    DT::datatable(ur_dd() %>%
                    janitor::clean_names(case = "title") %>%
                    rename("Urban/Rural Classification" = "Pat Ur8 2022"),
                  style = "bootstrap",
                  class = "table-bordered table-condensed",
                  rownames = FALSE,
                  options = list(
                    initComplete = JS(
                      "function(settings, json) {
                $(this.api().table().container()).find('input').css({'width': '115px'});
                }"
                    ), #Javascript to ensure that default filter text is not cut off for some columns
                    pageLength = 20,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  } else if (input$data_type_dd == "Number of Practices") {
    DT::datatable(practices_dd() %>%
                    select(-area) %>%
                    janitor::clean_names(case = "title") %>%
                    rename(`Practices GMS` = `Practices Gms`,
                           `Practices 17C` = `Practices 17c`,
                           `Practices 2C` = `Practices 2c`,
                           `Practices All` = `Practices all`),
                  style = "bootstrap",
                  class = "table-bordered table-condensed",
                  rownames = FALSE,
                  options = list(
                    initComplete = JS(
                      "function(settings, json) {
                $(this.api().table().container()).find('input').css({'width': '115px'});
                }"
                    ), #Javascript to ensure that default filter text is not cut off for some columns
                    pageLength = 20,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  } else if (input$data_type_dd == "Care Home") {
    DT::datatable(ch_dd() %>%
                    select(-area) %>%
                    janitor::clean_names(case = "title"), 
                  style = "bootstrap",
                  class = "table-bordered table-condensed",
                  rownames = FALSE,
                  options = list(
                    initComplete = JS(
                      "function(settings, json) {
                $(this.api().table().container()).find('input').css({'width': '115px'});
                }"
                    ), #Javascript to ensure that default filter text is not cut off for some columns
                    pageLength = 20,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  }
})

output$dd_download <- downloadHandler(
  filename = function() {
    if(input$data_type_dd == "List Size by Age/Sex") {
      paste0(input$data_type_dd,"_" ,input$time_period_dd,"_", input$area_type_dd,"_",quarter, ".xlsx")
    } else if (input$data_type_dd != "List Size by Age/Sex"){
      paste0(input$data_type_dd,"_" ,input$area_type_dd,"_", quarter, ".xlsx")
    } 
  },
  content = function(file) {
    if(input$data_type_dd == "List Size by Age/Sex" & input$time_period_dd == "Annual") {
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(annual_list_sizes_dd(), file)
    } else if (input$data_type_dd == "List Size by Age/Sex" & input$time_period_dd == "Quarterly"){
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(quarterly_list_sizes_dd(), file)
    } else if (input$data_type_dd == "List Size by SIMD"){
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(simd_dd(), file)
    } else if (input$data_type_dd == "List Size by Urban/Rural Classification"){
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(ur_dd(), file)
    } else if (input$data_type_dd == "Number of Practices"){
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(practices_dd(), file)
    } else if (input$data_type_dd == "Care Home"){
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(ch_dd(), file)
    }
  }
)

##This next bit of code is to render the dynamic text for the
#conditional boxes.
c_b_1_dd <- reactive({
  ifelse (input$area_type_dd == "Scotland",
          'This box can be used to select a specific
          health board, HSCP, cluster, or general
          practice if you select one of these in the
          box above.',
          paste0('This box can be used to select which
                 specific ', input$area_type_dd,
                 ' you want to download data for.')
  )})

output$conditional_button_1_dd_text <- renderText(c_b_1_dd())