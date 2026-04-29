##########################################################
# server_2b_trends_number_of_practices.R
# Output Review Dashboard
# Original author(s): Ryan Conway
# Original date: 2025-10

# Calls in modular server scripts for creating plots in the trends tab
##########################################################

observeEvent(input$area_type_trend_practice_no, {
  if(input$area_type_trend_practice_no == "Health Board")
  {updateSelectizeInput(inputId = "conditional_filter_1_trends_practice_no", choices = sort(unique(trends_hb_practice_no$area_name)))
  } else if (input$area_type_trend_practice_no == "HSCP")
  {updateSelectizeInput(inputId = "conditional_filter_1_trends_practice_no", choices = sort(unique(trends_hscp_practice_no$area_name)))
  }
  })

#observeEvent(input$area_type_trend_practice_no, {
#  if(input$area_type_trend_practice_no == "Health Board")
#  {updateSelectizeInput(inputId = "conditional_filter_2_trends_practice_no", choices = sort(unique(trends_hb_practice_no$area_name)))
#  } else if (input$area_type_trend_practice_no == "HSCP")
#  {updateSelectizeInput(inputId = "conditional_filter_2_trends_practice_no", choices = sort(unique(trends_hscp_practice_no$area_name)))
#  }
#})

# Filters

output$conditional_filter_1_trends_practice_no <- renderUI({
  if(input$area_type_trend_practice_no == "Scotland")
    shinyjs::delay(0, disable("conditional_filter_1_trends_practice_no"))
  selectizeInput(
    "conditional_filter_1_trends_practice_no",
    HTML(ifelse(input$area_type_trend_practice_no == "Scotland", 
                paste(""),
                paste(input$area_type_trend_practice_no))),
      
      #paste(input$area_type_trend_practice_no, "<b> 1 (mandatory)</b>")),
    choices = (NULL)  # Will show N/A if filter is bugged
  ) # end of selectizeInput
})

output$conditional_button_1_trends_practice_no <- renderUI({
  if(input$area_type_trend_practice_no == "Scotland")
    shinyjs::disable("conditional_button_1_trends_practice_no")
  actionButton(
    "area_1_info",
    label = "",
    icon = icon("info"),
    class = "down",
    style = "margin-left: -20px;")
})

#output$conditional_filter_2_trends_practice_no <- renderUI({
#  if(input$area_type_trend_practice_no == "Scotland")
#    return(NULL)
#  selectizeInput(
#    "conditional_filter_2_trends_practice_no",
#    HTML(paste(input$area_type_trend_practice_no, "<b> 2 (optional)</b>")),
#    choices = ("N/A")  #Will show N/A if filter is bugged
#  ) # end of selectizeInput
#})
#
#output$conditional_button_2_trends_practice_no <- renderUI({
#  if(input$area_type_trend_practice_no == "Scotland")
#    return(NULL)
#  actionButton(
#    "area_2_info",
#    label = "",
#    icon = icon("info"),
#    class = "down",
#    style = "margin-left: -20px;")
#})

# Data Wrangling

trends_practice_no <- reactive({
  if(input$area_type_trend_practice_no == "Scotland"){
    
    trends_scotland_practice_no %>% 
      pivot_longer(
        cols = starts_with("practices_"),
        names_to = "practice_type",
        values_to = "count"
      ) %>% 
      mutate(practice_type = str_to_upper(str_replace(practice_type, "practices_", "")),
             practice_type = ifelse(practice_type == "ALL", "All", practice_type),
             group_label = factor(paste(area_name, practice_type, sep = " - "), 
                                  levels = c("Scotland - All",
                                             "Scotland - GMS",
                                             "Scotland - 17C",
                                             "Scotland - 2C")))
    
  } else if (input$area_type_trend_practice_no == "Health Board") {
    
    trends_hb_practice_no %<>%
      filter(area_name == input$conditional_filter_1_trends_practice_no) %>% 
              # |area_name == input$conditional_filter_2_trends_practice_no
      pivot_longer(
        cols = starts_with("practices_"),
        names_to = "practice_type",
        values_to = "count"
      ) %>% 
      mutate(practice_type = str_to_upper(str_replace(practice_type, "practices_", "")),
             practice_type = ifelse(practice_type == "ALL", "All", practice_type),
             group_label = paste(area_name, practice_type, sep = " - "))
    
    no_prac_hb_order <- trends_hb_practice_no %>%
      mutate(prac_order = case_when(practice_type == "All" ~ 1,
                                    practice_type == "GMS" ~ 2,
                                    practice_type == "17C" ~ 3,
                                    practice_type == "2C" ~ 4)) %>%
      arrange(area_name, prac_order) %>%
      distinct(group_label)
    
    trends_hb_practice_no %<>%
      mutate(group_label = factor(group_label, levels = no_prac_hb_order$group_label))
    
  } else if (input$area_type_trend_practice_no == "HSCP") {
    
    trends_hscp_practice_no %<>%
      filter(area_name == input$conditional_filter_1_trends_practice_no) %>% 
             # |area_name == input$conditional_filter_2_trends_practice_no) %>% 
      pivot_longer(cols = starts_with("practices_"),
        names_to = "practice_type",
        values_to = "count"
      ) %>% 
      mutate(practice_type = str_to_upper(str_replace(practice_type, "practices_", "")),
             practice_type = ifelse(practice_type == "ALL", "All", practice_type),
             group_label = paste(area_name, practice_type, sep = " - ")) 
    
    no_prac_hscp_order <- trends_hscp_practice_no %>%
      mutate(prac_order = case_when(practice_type == "All" ~ 1,
                                    practice_type == "GMS" ~ 2,
                                    practice_type == "17C" ~ 3,
                                    practice_type == "2C" ~ 4)) %>%
      arrange(area_name, prac_order) %>%
      distinct(group_label)
    
    trends_hscp_practice_no %<>%
      mutate(group_label = factor(group_label, levels = no_prac_hscp_order$group_label))
    
  } 
})

# Create Line Graph

output$trends_practice_no_plot <- renderPlotly({
    
    plot <- plot_ly(data = trends_practice_no(), x=~`date`, y=~`count`, color = ~`group_label`,
                    textposition = 'none', type = "scatter", mode = "lines",
                    colors = c( "#3F3685", "#9B4393", "#0078D4", "#83BB26"),
                    hovertemplate = paste(" Date: %{x}<br>","Count: %{y}")) %>% 
      #Layout
      layout(annotations = list(),
             title = ifelse(input$area_type_trend_practice_no == "Scotland", 
                            paste0("Number of GP Practices as at 1 April ", 
                                   year(min(trends_scotland_practice_no$date)), " to ", 
                                   year(max(trends_scotland_practice_no$date)), ", Scotland"),
                            paste0("Number of GP Practices as at 1 April ", 
                                   year(min(trends_scotland_practice_no$date)), " to ", 
                                   year(max(trends_scotland_practice_no$date)), ", ", 
                                   input$conditional_filter_1_trends_practice_no)),
             yaxis = list(title = "Practices", rangemode="tozero", fixedrange=TRUE),
             xaxis = list(title = "Year", fixedrange=FALSE, tickangle = 0),
             font = list(family = 'Arial, sans-serif'), # Font
             margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
      config(displaylogo = F)
  
})

# # data download
output$trends_practice_no_table <- DT::renderDataTable({

    DT::datatable(trends_practice_no() %>%
                    select(-c(group_label, area)) %>%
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
                    pageLength = 10,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
})

output$trends_practice_no_download <- downloadHandler(
  filename = function(){
    if (input$area_type_trend_practice_no == "Scotland") {
      # Write the dataset to the `file` that will be downloaded
      paste0("no_of_practices_scotland", quarter, ".xlsx")
    } else if (input$area_type_trend_practice_no %in% c("Health Board", "HSCP")){
      # Write the dataset to the `file` that will be downloaded
      paste0("no_of_practices_", input$conditional_filter_1_trends_practice_no, "_", quarter, ".xlsx")
    } 
  },
  content = function(file) {
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(trends_practice_no(), file)
  }
)

#This next bit of code produces the text for the conditional filter button
c_b_1_trend_practice_no <- reactive({
  ifelse (input$area_type_trend_practice_no == "Scotland",
          'This box can be used to select a specific
          health board or HSCP if you select one of these in the
          box above.',
          paste0('This box can be used to select which
                 specific ', input$area_type_trend_practice_no,
                 ' you want to view data for.')
  )})

output$conditional_button_1_trends_practice_no <- renderText(c_b_1_trend_practice_no())
