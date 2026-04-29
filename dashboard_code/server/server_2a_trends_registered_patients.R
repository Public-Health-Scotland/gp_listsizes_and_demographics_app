##########################################################
# server_2a_trends_registered_patients.R
# Output Review Dashboard
# Original author(s): Ryan Conway
# Original date: 2025-08

# Calls in modular server scripts for creating plots in the trends tab
##########################################################

# Observe the "Type" input and update the list in the "Location" input based on this type
observeEvent(input$time_period_trend_rp, {
  if(input$time_period_trend_rp == "Annual")
  {observeEvent(input$area_type_trend_rp, {
      if(input$area_type_trend_rp == "Health Board")
        {updateSelectizeInput(inputId = "conditional_filter_1_trends_rp", choices = sort(unique(trends_annual_hb_list_sizes$area_name)))
        } else if (input$area_type_trend_rp == "HSCP")
          {updateSelectizeInput(inputId = "conditional_filter_1_trends_rp", choices = sort(unique(trends_annual_hscp_list_sizes$area_name)))
          } else if (input$area_type_trend_rp == "Cluster")
            {updateSelectizeInput(inputId = "conditional_filter_1_trends_rp", choices = sort(unique(trends_annual_cluster_list_sizes$area_name)))
            } else if (input$area_type_trend_rp == "Practice")
            {updateSelectizeInput(inputId = "conditional_filter_1_trends_rp", choices = sort(unique(trends_annual_practice_list_sizes$area_name)))
              }
  })
    } else if (input$time_period_trend_rp == "Quarterly")
    {observeEvent(input$area_type_trend_rp, {
      if(input$area_type_trend_rp == "Health Board")
      {updateSelectizeInput(inputId = "conditional_filter_1_trends_rp", choices = sort(unique(trends_quarterly_hb_list_sizes$area_name)))
      } else if (input$area_type_trend_rp == "HSCP")
      {updateSelectizeInput(inputId = "conditional_filter_1_trends_rp", choices = sort(unique(trends_quarterly_hscp_list_sizes$area_name)))
      } else if (input$area_type_trend_rp == "Cluster")
      {updateSelectizeInput(inputId = "conditional_filter_1_trends_rp", choices = sort(unique(trends_quarterly_cluster_list_sizes$area_name)))
      } else if (input$area_type_trend_rp == "Practice")
      {updateSelectizeInput(inputId = "conditional_filter_1_trends_rp", choices = sort(unique(trends_quarterly_practice_list_sizes$area_name)))
      }
    })
    }
})

# Observe the "Type" input and update the list in the "Location" input based on this type
observeEvent(input$time_period_trend_rp, {
  if(input$time_period_trend_rp == "Annual")
  {observeEvent(input$area_type_trend_rp, {
    if(input$area_type_trend_rp == "Health Board")
    {updateSelectizeInput(inputId = "conditional_filter_2_trends_rp", choices = c("", sort(unique(trends_annual_hb_list_sizes$area_name))))
    } else if (input$area_type_trend_rp == "HSCP")
    {updateSelectizeInput(inputId = "conditional_filter_2_trends_rp", choices = c("", sort(unique(trends_annual_hscp_list_sizes$area_name))))
    } else if (input$area_type_trend_rp == "Cluster")
    {updateSelectizeInput(inputId = "conditional_filter_2_trends_rp", choices = c("", sort(unique(trends_annual_cluster_list_sizes$area_name))))
    } else if (input$area_type_trend_rp == "Practice")
    {updateSelectizeInput(inputId = "conditional_filter_2_trends_rp", choices = c("", sort(unique(trends_annual_practice_list_sizes$area_name))))
    }
  })
  } else if (input$time_period_trend_rp == "Quarterly")
  {observeEvent(input$area_type_trend_rp, {
    if(input$area_type_trend_rp == "Health Board")
    {updateSelectizeInput(inputId = "conditional_filter_2_trends_rp", choices = c("", sort(unique(trends_quarterly_hb_list_sizes$area_name))))
    } else if (input$area_type_trend_rp == "HSCP")
    {updateSelectizeInput(inputId = "conditional_filter_2_trends_rp", choices = c("", sort(unique(trends_quarterly_hscp_list_sizes$area_name))))
    } else if (input$area_type_trend_rp == "Cluster")
    {updateSelectizeInput(inputId = "conditional_filter_2_trends_rp", choices = c("", sort(unique(trends_quarterly_cluster_list_sizes$area_name))))
    } else if (input$area_type_trend_rp == "Practice")
    {updateSelectizeInput(inputId = "conditional_filter_2_trends_rp", choices = c("", sort(unique(trends_quarterly_practice_list_sizes$area_name))))
    }
  })
  }
})

# Observe the "Type" input and update the list in the "Location" input based on this type
observeEvent(input$time_period_trend_rp, {
  if(input$time_period_trend_rp == "Annual")
  {observeEvent(input$area_type_trend_rp, {
    if(input$area_type_trend_rp == "Scotland")
    {updateSelectizeInput(inputId = "age_group_trends_rp", choices = c("All", sort(setdiff(unique(trends_annual_scotland_list_sizes$age_group), "All"))))  #Makes all show first
    } else if (input$area_type_trend_rp == "Health Board")
    {updateSelectizeInput(inputId = "age_group_trends_rp", choices = c("All", sort(setdiff(unique(trends_annual_hb_list_sizes$age_group), "All"))))  #Makes all show first
    } else if (input$area_type_trend_rp == "HSCP")
    {updateSelectizeInput(inputId = "age_group_trends_rp", choices = c("All", sort(setdiff(unique(trends_annual_hscp_list_sizes$age_group), "All"))))  #Makes all show first
    } else if (input$area_type_trend_rp == "Cluster")
    {updateSelectizeInput(inputId = "age_group_trends_rp", choices = c("All", sort(setdiff(unique(trends_annual_cluster_list_sizes$age_group), "All"))))  #Makes all show first
    } else if (input$area_type_trend_rp == "Practice")
    {updateSelectizeInput(inputId = "age_group_trends_rp", choices = c("All", sort(setdiff(unique(trends_annual_practice_list_sizes$age_group), "All"))))  #Makes all show first
    }
  })
  } else if (input$time_period_trend_rp == "Quarterly")
  {observeEvent(input$area_type_trend_rp, {
    if(input$area_type_trend_rp == "Scotland")
    {updateSelectizeInput(inputId = "age_group_trends_rp", choices = c("All", sort(setdiff(unique(trends_quarterly_scotland_list_sizes$age_group), "All"))))  #Makes all show first
    } else if (input$area_type_trend_rp == "Health Board")
    {updateSelectizeInput(inputId = "age_group_trends_rp", choices = c("All", sort(setdiff(unique(trends_quarterly_hb_list_sizes$age_group), "All"))))  #Makes all show first
    } else if (input$area_type_trend_rp == "HSCP")
    {updateSelectizeInput(inputId = "age_group_trends_rp", choices = c("All", sort(setdiff(unique(trends_quarterly_hscp_list_sizes$age_group), "All"))))  #Makes all show first
    } else if (input$area_type_trend_rp == "Cluster")
    {updateSelectizeInput(inputId = "age_group_trends_rp", choices = c("All", sort(setdiff(unique(trends_quarterly_cluster_list_sizes$age_group), "All"))))  #Makes all show first
    } else if (input$area_type_trend_rp == "Practice")
    {updateSelectizeInput(inputId = "age_group_trends_rp", choices = c("All", sort(setdiff(unique(trends_quarterly_practice_list_sizes$age_group), "All"))))  #Makes all show first
    }
  })
  }
})

# Observe the "Type" input and update the list in the "Location" input based on this type
observeEvent(input$time_period_trend_rp, {
  if(input$time_period_trend_rp == "Annual")
  {observeEvent(input$area_type_trend_rp, {
    if(input$area_type_trend_rp == "Scotland")
    {updateSelectizeInput(inputId = "sex_trends_rp", choices = sort(unique(trends_annual_scotland_list_sizes$sex)))
    } else if (input$area_type_trend_rp == "Health Board")
    {updateSelectizeInput(inputId = "sex_trends_rp", choices = sort(unique(trends_annual_hb_list_sizes$sex)))
    } else if (input$area_type_trend_rp == "HSCP")
    {updateSelectizeInput(inputId = "sex_trends_rp", choices = sort(unique(trends_annual_hscp_list_sizes$sex)))
    } else if (input$area_type_trend_rp == "Cluster")
    {updateSelectizeInput(inputId = "sex_trends_rp", choices = sort(unique(trends_annual_cluster_list_sizes$sex)))
    } else if (input$area_type_trend_rp == "Practice")
    {updateSelectizeInput(inputId = "sex_trends_rp", choices = sort(unique(trends_annual_practice_list_sizes$sex)))
    }
  })
  } else if (input$time_period_trend_rp == "Quarterly")
  {observeEvent(input$area_type_trend_rp, {
    if(input$area_type_trend_rp == "Scotland")
    {updateSelectizeInput(inputId = "sex_trends_rp", choices = sort(unique(trends_annual_scotland_list_sizes$sex)))
    } else if (input$area_type_trend_rp == "Health Board")
    {updateSelectizeInput(inputId = "sex_trends_rp", choices = sort(unique(trends_annual_hb_list_sizes$sex)))
    } else if (input$area_type_trend_rp == "HSCP")
    {updateSelectizeInput(inputId = "sex_trends_rp", choices = sort(unique(trends_quarterly_hscp_list_sizes$sex)))
    } else if (input$area_type_trend_rp == "Cluster")
    {updateSelectizeInput(inputId = "sex_trends_rp", choices = sort(unique(trends_quarterly_cluster_list_sizes$sex)))
    } else if (input$area_type_trend_rp == "Practice")
    {updateSelectizeInput(inputId = "sex_trends_rp", choices = sort(unique(trends_quarterly_practice_list_sizes$sex)))
    }
  })
  }
})

# Filters

output$conditional_filter_1_trends_rp <- renderUI({
    if(input$area_type_trend_rp == "Scotland")
      shinyjs::delay(0, disable("conditional_filter_1_trends_rp"))
  selectizeInput(
    "conditional_filter_1_trends_rp",
    HTML(ifelse(input$area_type_trend_rp == "Scotland", 
                paste(""),
                paste(input$area_type_trend_rp, "<b> 1 (mandatory)</b>"))),
    choices = ("")  # Will show N/A if filter is bugged
  ) # end of selectizeInput
})

output$conditional_button_1_trends_rp <- renderUI({
  if(input$area_type_trend_rp == "Scotland")
      shinyjs::disable("conditional_button_1_trends_rp")
  actionButton(
    "area_1_info",
    label = "",
    icon = icon("info"),
    class = "down",
    style = "margin-left: -20px;")
})

output$conditional_filter_2_trends_rp <- renderUI({
  if(input$area_type_trend_rp == "Scotland")
    shinyjs::delay(0, disable("conditional_filter_2_trends_rp"))
  selectizeInput(
    "conditional_filter_2_trends_rp",
    HTML(ifelse(input$area_type_trend_rp == "Scotland", 
                paste(""),
                paste(input$area_type_trend_rp, "<b> 2 (optional)</b>"))),
    choices = ("")  #Will show N/A if filter is bugged
  ) # end of selectizeInput
})

output$conditional_button_2_trends_rp <- renderUI({
  if(input$area_type_trend_rp == "Scotland")
    shinyjs::disable("conditional_button_2_trends_rp")
  actionButton(
    "area_2_info",
    label = "",
    icon = icon("info"),
    class = "down",
    style = "margin-left: -20px;")
})


output$age_group_trends_rp <- renderUI({
  selectizeInput(
    "age_group_trends_rp",
    HTML("Age Group"),
    choices = c("All", sort(setdiff(unique(trends_annual_scotland_list_sizes$age_group), "All")))  #Makes all show first
  ) # end of selectizeInput
})


output$sex_trends_rp <- renderUI({
  selectizeInput(
    "sex_trends_rp",
    HTML("Sex"),
    choices = sort(unique(trends_annual_scotland_list_sizes$sex))  #Will show N/A if filter is bugged
  ) # end of selectizeInput
})


# Data Wrangling (Annual)

trends_annual_list_sizes_rp <- reactive({
  if(input$area_type_trend_rp == "Scotland"){
    
    trends_annual_scotland_list_sizes <- trends_annual_scotland_list_sizes %>%
      filter(age_group %in% input$age_group_trends_rp) %>% # "%in%" to remove error on first rendering
      filter(sex == input$sex_trends_rp)
    
  } else if (input$area_type_trend_rp == "Health Board") {
    
    trends_annual_hb_list_sizes <- trends_annual_hb_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_rp | area_name == input$conditional_filter_2_trends_rp) %>% 
      filter(age_group == input$age_group_trends_rp) %>% 
      filter(sex == input$sex_trends_rp) %>%
      arrange(date)
    
  } else if (input$area_type_trend_rp == "HSCP") {
    
    trends_annual_hscp_list_sizes <- trends_annual_hscp_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_rp | area_name == input$conditional_filter_2_trends_rp) %>% 
      filter(age_group == input$age_group_trends_rp) %>% 
      filter(sex == input$sex_trends_rp) %>%
      arrange(date)
    
  } else if (input$area_type_trend_rp == "Cluster") {
    
    trends_annual_cluster_list_sizes <- trends_annual_cluster_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_rp | area_name == input$conditional_filter_2_trends_rp) %>% 
      filter(age_group == input$age_group_trends_rp) %>% 
      filter(sex == input$sex_trends_rp) %>%
      arrange(date)
    
  } else if (input$area_type_trend_rp == "Practice") {
    
    trends_annual_practice_list_sizes <- trends_annual_practice_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_rp | area_name == input$conditional_filter_2_trends_rp) %>% 
      filter(age_group == input$age_group_trends_rp) %>% 
      filter(sex == input$sex_trends_rp) %>%
      arrange(date)
  }
})

# Data Wrangling (Quarterly)

trends_quarterly_list_sizes_rp <- reactive({
  if(input$area_type_trend_rp == "Scotland"){
    
    trends_quarterly_scotland_list_sizes <- trends_quarterly_scotland_list_sizes %>%
      filter(age_group == input$age_group_trends_rp) %>% 
      filter(sex == input$sex_trends_rp)
    
  } else if (input$area_type_trend_rp == "Health Board") {
    
    trends_quarterly_hb_list_sizes <- trends_quarterly_hb_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_rp | area_name == input$conditional_filter_2_trends_rp) %>% 
      filter(age_group == input$age_group_trends_rp) %>% 
      filter(sex == input$sex_trends_rp) %>%
      arrange(date)
    
  } else if (input$area_type_trend_rp == "HSCP") {
    
    trends_quarterly_hscp_list_sizes <- trends_quarterly_hscp_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_rp | area_name == input$conditional_filter_2_trends_rp) %>% 
      filter(age_group == input$age_group_trends_rp) %>% 
      filter(sex == input$sex_trends_rp) %>%
      arrange(date)
    
  } else if (input$area_type_trend_rp == "Cluster") {
    
    trends_quarterly_cluster_list_sizes <- trends_quarterly_cluster_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_rp | area_name == input$conditional_filter_2_trends_rp) %>% 
      filter(age_group == input$age_group_trends_rp) %>% 
      filter(sex == input$sex_trends_rp) %>%
      arrange(date)
    
  } else if (input$area_type_trend_rp == "Practice") {
    
    trends_quarterly_practice_list_sizes <- trends_quarterly_practice_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_rp | area_name == input$conditional_filter_2_trends_rp) %>% 
      filter(age_group == input$age_group_trends_rp) %>% 
      filter(sex == input$sex_trends_rp) %>%
      arrange(date)
  }
})

# Create Line Graph

output$trendsrp_plot <- renderPlotly({
  
  if (input$time_period_trend_rp == "Annual"){
    
    plot <- plot_ly(data = trends_annual_list_sizes_rp(), x=~`date`, y=~`list_size`, color=~`area_name`,
                    textposition = 'none', type = "scatter", mode = "lines", 
                    colors = c("#9B4393", "#3F3685"),
                    hovertemplate = paste(" Date: %{x}<br>","Count: %{y}")) %>% 
      #Layout
      layout(annotations = list(),
             title = "Annual trend of registered patients as at 1 April",
             yaxis = list(title = "Patient Count", rangemode="tozero", fixedrange=TRUE),
             xaxis = list(title = "Year", fixedrange=FALSE, tickangle = 0),
             font = list(family = 'Arial, sans-serif'), # Font
             margin = list(pad = 4, t = 50, r = 30),
             showlegend = TRUE) %>%   # margin-paddings
      config(displaylogo = F)
    
  } else if (input$time_period_trend_rp == "Quarterly"){
    
    plot <- plot_ly(data = trends_quarterly_list_sizes_rp(), x=~`date`, y=~`list_size`, color=~`area_name`,
                    textposition = 'none', type = "scatter", mode = "lines", colors = c("#9B4393", "#3F3685"),
                    hovertemplate = paste(" Date: %{x}<br>","Count: %{y}")) %>% 
      #Layout
      layout(annotations = list(),
             title = "Quarterly trend of registered patients",
             yaxis = list(title = "Patient Count", rangemode="tozero", fixedrange=TRUE),
             xaxis = list(title = "Year", fixedrange=FALSE, tickangle = 0),
             font = list(family = 'Arial, sans-serif'), # Font
             margin = list(pad = 4, t = 50, r = 30),
             showlegend = TRUE) %>%   # margin-paddings
      config(displaylogo = F)
  }
})

# # data download
output$trends_rp_table <- DT::renderDataTable({
  if (input$time_period_trend_rp == "Annual") {
    DT::datatable(trends_annual_list_sizes_rp() %>%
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
                    pageLength = 10,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  } else if (input$time_period_trend_rp == "Quarterly") {
    DT::datatable(trends_quarterly_list_sizes_rp() %>%
                    select(-area) %>%
                    janitor::clean_names(case = "title")
                  , style = "bootstrap",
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
  }
})

output$trendsrp_download <- downloadHandler(
  filename = function(){
    if (input$time_period_trend_rp == "Annual" & input$area_type_trend_rp == "Scotland") {
      # Write the dataset to the `file` that will be downloaded
      paste0("listsize_annual_trend_Scotland_", quarter, ".xlsx")
    } else if (input$time_period_trend_rp == "Quarterly"& input$area_type_trend_rp == "Scotland"){
      # Write the dataset to the `file` that will be downloaded
      paste0("listsize_quarter_trend_Scotland_", quarter, ".xlsx")
    } else if (input$time_period_trend_rp == "Annual" & input$area_type_trend_rp != "Scotland"){
      paste0("listsize_annual_trend_", input$conditional_filter_1_trends_rp,"_",
             input$conditional_filter_2_trends_rp,
             "_", quarter, ".xlsx")
    } else if (input$time_period_trend_rp == "Quarterly" & input$area_type_trend_rp != "Scotland"){
      paste0("listsize_quarter_trend_", input$conditional_filter_1_trends_rp,"_",
             input$conditional_filter_2_trends_rp,
             "_", quarter, ".xlsx")
    }
  },
  content = function(file) {
    if (input$time_period_trend_rp == "Annual") {
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(trends_annual_list_sizes_rp(), file)
    } else if (input$time_period_trend_rp == "Quarterly"){
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(trends_quarterly_list_sizes_rp(), file)
    }
  }
)

#This next bit of code generates the text for the conditional
#buttons.
c_b_1_trend_rp <- reactive({
  ifelse (input$area_type_trend_rp == "Scotland",
          'This box can be used to select a specific
          health board, HSCP, cluster, or general
          practice if you select one of these in the
          box above.',
          paste0('This box can be used to select which
                 specific ', input$area_type_trend_rp,
                 ' you want to view data for.')
  )})

output$conditional_button_1_trend_rp_text <- renderText(c_b_1_trend_rp())

c_b_2_trend_rp <- reactive({
  ifelse (input$area_type_trend_rp == "Scotland",
          'This box can be used to select a second specific
          health board, HSCP, cluster, or general
          practice if you select one of these in the
          geographical area type box above',
          paste0('This box can be used to select which
                 specific ', input$area_type_trend_rp,
                 ' you want to view data for.')
  )})

output$conditional_button_2_trend_rp_text <- renderText(c_b_2_trend_rp())
