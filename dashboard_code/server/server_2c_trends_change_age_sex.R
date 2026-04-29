##########################################################
# server_2c_trends_change_age_sex.R
# Output Review Dashboard
# Original author(s): Ryan Conway
# Original date: 2025-10

# Calls in modular server scripts for creating plots in the trends tab
##########################################################
# Observe the "Type" input and update the list in the "Location" input based on this type
observeEvent(input$time_period_trend_age_sex, {
  if(input$time_period_trend_age_sex == "Annual")
  {observeEvent(input$area_type_trend_age_sex, {
    if(input$area_type_trend_age_sex == "Health Board")
    {updateSelectizeInput(inputId = "conditional_filter_1_trends_age_sex", choices = sort(unique(trends_annual_hb_list_sizes$area_name)))
    } else if (input$area_type_trend_age_sex == "HSCP")
    {updateSelectizeInput(inputId = "conditional_filter_1_trends_age_sex", choices = sort(unique(trends_annual_hscp_list_sizes$area_name)))
    } else if (input$area_type_trend_age_sex == "Cluster")
    {updateSelectizeInput(inputId = "conditional_filter_1_trends_age_sex", choices = sort(unique(trends_annual_cluster_list_sizes$area_name)))
    } else if (input$area_type_trend_age_sex == "Practice")
    {updateSelectizeInput(inputId = "conditional_filter_1_trends_age_sex", choices = sort(unique(trends_annual_practice_list_sizes$area_name)))
    }
  })
  } else if (input$time_period_trend_age_sex == "Quarterly")
  {observeEvent(input$area_type_trend_age_sex, {
    if(input$area_type_trend_age_sex == "Health Board")
    {updateSelectizeInput(inputId = "conditional_filter_1_trends_age_sex", choices = sort(unique(trends_quarterly_hb_list_sizes$area_name)))
    } else if (input$area_type_trend_age_sex == "HSCP")
    {updateSelectizeInput(inputId = "conditional_filter_1_trends_age_sex", choices = sort(unique(trends_quarterly_hscp_list_sizes$area_name)))
    } else if (input$area_type_trend_age_sex == "Cluster")
    {updateSelectizeInput(inputId = "conditional_filter_1_trends_age_sex", choices = sort(unique(trends_quarterly_cluster_list_sizes$area_name)))
    } else if (input$area_type_trend_age_sex == "Practice")
    {updateSelectizeInput(inputId = "conditional_filter_1_trends_age_sex", choices = sort(unique(trends_quarterly_practice_list_sizes$area_name)))
    }
  })
  }
})

# Filters

output$conditional_filter_1_trends_age_sex <- renderUI({
  if(input$area_type_trend_age_sex == "Scotland")
    shinyjs::delay(0, disable("conditional_filter_1_trends_age_sex"))
  selectizeInput(
    "conditional_filter_1_trends_age_sex",
    HTML(ifelse(input$area_type_trend_age_sex == "Scotland", 
                paste(""),
                paste(input$area_type_trend_age_sex))),
    choices = (NULL)  # Will show N/A if filter is bugged
  ) # end of selectizeInput
})

output$conditional_button_1_trends_age_sex <- renderUI({
  if(input$area_type_trend_age_sex == "Scotland")
    shinyjs::disable("conditional_button_1_trends_age_sex")
  actionButton(
    "area_1_info",
    label = "",
    icon = icon("info"),
    class = "down",
    style = "margin-left: -20px;")
})

# Data Wrangling (Annual)

trends_annual_list_sizes_age_sex <- reactive({
  if(input$area_type_trend_age_sex == "Scotland"){
    
    trends_annual_scotland_list_sizes <- trends_annual_scotland_list_sizes %>%
      # Dont need "All" category for population pyramid
      filter(sex != "All", age_group != "All") %>% 
      # Only need min and max dates
      filter(date == min(date) | date == max(date)) %>% 
      # splitting male and female values
      mutate(`list_size` = ifelse(sex == "Male", yes = `list_size`, no = -`list_size`)) %>% 
      mutate(absval = abs(`list_size`))
    
  } else if (input$area_type_trend_age_sex == "Health Board") {
    
    trends_annual_hb_list_sizes <- trends_annual_hb_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_age_sex) %>% 
      # Dont need "All" category for population pyramid
      filter(sex != "All", age_group != "All") %>% 
      # Only need min and max dates
      filter(date == min(date) | date == max(date)) %>% 
      # splitting male and female values
      mutate(`list_size` = ifelse(sex == "Male", yes = `list_size`, no = -`list_size`)) %>% 
      mutate(absval = abs(`list_size`))
    
  } else if (input$area_type_trend_age_sex == "HSCP") {
    
    trends_annual_hscp_list_sizes <- trends_annual_hscp_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_age_sex) %>% 
      # Dont need "All" category for population pyramid
      filter(sex != "All", age_group != "All") %>% 
      # Only need min and max dates
      filter(date == min(date) | date == max(date)) %>% 
      # splitting male and female values
      mutate(`list_size` = ifelse(sex == "Male", yes = `list_size`, no = -`list_size`)) %>% 
      mutate(absval = abs(`list_size`))
    
  } else if (input$area_type_trend_age_sex == "Cluster") {
    
    trends_annual_cluster_list_sizes <- trends_annual_cluster_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_age_sex) %>% 
      # Dont need "All" category for population pyramid
      filter(sex != "All", age_group != "All") %>% 
      # Only need min and max dates
      filter(date == min(date) | date == max(date)) %>% 
      # splitting male and female values
      mutate(`list_size` = ifelse(sex == "Male", yes = `list_size`, no = -`list_size`)) %>% 
      mutate(absval = abs(`list_size`))
    
  } else if (input$area_type_trend_age_sex == "Practice") {
    
    trends_annual_practice_list_sizes <- trends_annual_practice_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_age_sex) %>% 
      # Dont need "All" category for population pyramid
      filter(sex != "All", age_group != "All") %>% 
      # Only need min and max dates
      filter(date == min(date) | date == max(date)) %>% 
      # splitting male and female values
      mutate(`list_size` = ifelse(sex == "Male", yes = `list_size`, no = -`list_size`)) %>% 
      mutate(absval = abs(`list_size`))
  }
})

# Data Wrangling (Quarterly)

trends_quarterly_list_sizes_age_sex <- reactive({
  if(input$area_type_trend_age_sex == "Scotland"){
    
    trends_quarterly_scotland_list_sizes <- trends_quarterly_scotland_list_sizes %>%
      # Dont need "All" category for population pyramid
      filter(sex != "All", age_group != "All") %>% 
      # Only need min and max dates
      filter(date == min(date) | date == max(date)) %>% 
      # splitting male and female values
      mutate(`list_size` = ifelse(sex == "Female", yes = `list_size`, no = -`list_size`)) %>% 
      mutate(absval = abs(`list_size`))
    
  } else if (input$area_type_trend_age_sex == "Health Board") {
    
    trends_quarterly_hb_list_sizes <- trends_quarterly_hb_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_age_sex) %>% 
      # Dont need "All" category for population pyramid
      filter(sex != "All", age_group != "All") %>% 
      # Only need min and max dates
      filter(date == min(date) | date == max(date)) %>% 
      # splitting male and female values
      mutate(`list_size` = ifelse(sex == "Female", yes = `list_size`, no = -`list_size`)) %>% 
      mutate(absval = abs(`list_size`))
    
  } else if (input$area_type_trend_age_sex == "HSCP") {
    
    trends_quarterly_hscp_list_sizes <- trends_quarterly_hscp_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_age_sex) %>% 
      # Dont need "All" category for population pyramid
      filter(sex != "All", age_group != "All") %>% 
      # Only need min and max dates
      filter(date == min(date) | date == max(date)) %>% 
      # splitting male and female values
      mutate(`list_size` = ifelse(sex == "Female", yes = `list_size`, no = -`list_size`)) %>% 
      mutate(absval = abs(`list_size`))
    
  } else if (input$area_type_trend_age_sex == "Cluster") {
    
    trends_quarterly_cluster_list_sizes <- trends_quarterly_cluster_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_age_sex) %>% 
      # Dont need "All" category for population pyramid
      filter(sex != "All", age_group != "All") %>% 
      # Only need min and max dates
      filter(date == min(date) | date == max(date)) %>% 
      # splitting male and female values
      mutate(`list_size` = ifelse(sex == "Female", yes = `list_size`, no = -`list_size`)) %>% 
      mutate(absval = abs(`list_size`))
    
  } else if (input$area_type_trend_age_sex == "Practice") {
    
    trends_quarterly_practice_list_sizes <- trends_quarterly_practice_list_sizes %>%
      filter(area_name == input$conditional_filter_1_trends_age_sex) %>% 
      # Dont need "All" category for population pyramid
      filter(sex != "All", age_group != "All") %>% 
      # Only need min and max dates
      filter(date == min(date) | date == max(date)) %>% 
      # splitting male and female values
      mutate(`list_size` = ifelse(sex == "Female", yes = `list_size`, no = -`list_size`)) %>% 
      mutate(absval = abs(`list_size`))
  }
})

# Create population pyramid

output$trends_age_sex_plot <- renderPlotly({
  
  
  
  # Get distinct dates
  annual_dates <- c(min(unique(trends_annual_list_sizes_age_sex()$date)), max(unique(trends_annual_list_sizes_age_sex()$date)))
  n_years <- length(annual_dates)
  quarterly_dates <- c(min(unique(trends_quarterly_list_sizes_age_sex()$date)), max(unique(trends_quarterly_list_sizes_age_sex()$date)))
  n_quarters <- length(quarterly_dates)
  
  
  if (input$time_period_trend_age_sex == "Annual"){
    
    offset_step <- 0.4  # how far each year is shifted — tweak this for spacing
    
    plot <- plot_ly()
    
    max_pop <- ceiling((max(abs(trends_annual_list_sizes_age_sex()$`list_size`))/1000))*1000
    
    tick_vals <- if(any(is.infinite(c(-max_pop,max_pop)))) c(0, 10) else seq(-max_pop, max_pop, length.out = 5)
    tick_text <- abs(tick_vals)
    
      d_formatted <- format(as.Date(annual_dates), "%Y")
      data_year <- trends_annual_list_sizes_age_sex() %>%
        #filter(date %in% annual_dates) %>%
        mutate(list_size_adj = ifelse(sex == "Female", -abs(list_size), abs(list_size)))
      
      # male / female subsets
      male_data <- data_year %>% filter(sex == "Male")
      female_data <- data_year %>% filter(sex == "Female")
      
      
      # Add female trace (single color) max date
      plot <- plot %>%
        add_trace(
          data = female_data %>% 
            filter(date == max(date, na.rm = TRUE)),
          x = ~list_size_adj,
          y = ~age_group,
          name = paste0("Female ", max(d_formatted)),
          type = "bar",
          orientation = "h",
          marker = list(color = "#9B4393"),
          width = .8,
          hovertext = ~absval,
          opacity = 0.8,
          hovertemplate = paste0(
            "Year: ", max(d_formatted),
            "<br>Sex: Female",
            "<br>Age: %{y}",
            "<br>Count: %{hovertext}"
          )
        )
      # Add female trace (single color) min date
      plot <- plot %>%
        add_trace(
          data = female_data %>% 
            filter(date == min(date, na.rm = TRUE)),
          x = ~list_size_adj,
          y = ~age_group,
          name = paste0("Female ", min(d_formatted)),
          type = "bar",
          orientation = "h",
          marker = list(color = "#E394D3"),
          width = .4,
          hovertext = ~absval,
          opacity = 0.9,
          hovertemplate = paste0(
            "Year: ", min(d_formatted),
            "<br>Sex: Female",
            "<br>Age: %{y}",
            "<br>Count: %{hovertext}"
          )
        )
      # Add male trace (single color) max date
      plot <- plot %>%
        add_trace(
          data = male_data %>%
            filter(date == max(date, na.rm = TRUE)),
          x = ~list_size_adj,
          y = ~age_group,
          name = paste0("Male ", max(d_formatted)),
          type = "bar",
          orientation = "h",
          marker = list(color = "#3F3685"),
          width = .8,
          hovertext = ~absval,
          opacity = 0.8,
          hovertemplate = paste0(
            "Year: ", max(d_formatted),
            "<br>Sex: Male",
            "<br>Age: %{y}",
            "<br>Count:%{hovertext}"
          )
        )
      # Add male trace (single color) min date
      plot <- plot %>%
        add_trace(
          data = male_data %>%
            filter(date == min(date, na.rm = TRUE)),
          x = ~list_size_adj,
          y = ~age_group,
          name = paste0("Male ", min(d_formatted)),
          type = "bar",
          orientation = "h",
          marker = list(color = "#8A7AE0"),
          width = .4,
          hovertext = ~absval,
          opacity = 0.9,
          hovertemplate = paste0(
            "Year: ", min(d_formatted),
            "<br>Sex: Male",
            "<br>Age: %{y}",
            "<br>Count:%{hovertext}"
          )
        )
    #}
    
    plot <- plot %>%
      layout(
        title = "Population Pyramid by Age, Sex, and Year",
        #barmode = "group",
        bargap = 1, 
        barmode = 'overlay',
        yaxis = list(
          title = list(text = HTML(paste0("Age group")),
                       standoff = 2L),
          categoryorder = "array",
          categoryarray = rev(unique(trends_annual_list_sizes_age_sex()$age_group)),
          autorange="reversed"
        ),
        xaxis = list(
          title = "Patient count",
          #tickvals = c(-200000, -150000, -100000, -50000, 0, 50000, 100000, 150000, 200000), # for summary
          #ticktext = c("200,000", "150,000", "100,000", "50,000", "0", "50,000", "100,000", "150,000", "200,000"),
          tickvals = tick_vals,
          ticktext = tick_text,
          zeroline = TRUE,
          zerolinewidth = 1
        ),
        font = list(family = 'Arial, sans-serif'),
        margin = list(pad = 4, t = 50, r = 30),
        legend = list(title = list(text = "Sex / Year"))
      ) %>%
      config(displaylogo = FALSE)
    
    plot
    } else if (input$time_period_trend_age_sex == "Quarterly"){
  
      offset_step <- 0.4  # how far each year is shifted — tweak this for spacing
    
      plot <- plot_ly()
        
      max_pop <- ceiling((max(abs(trends_quarterly_list_sizes_age_sex()$`list_size`))/1000))*1000
      
      tick_vals <- if(any(is.infinite(c(-max_pop,max_pop)))) c(0, 10) else seq(-max_pop, max_pop, length.out = 5)
      tick_text <- abs(tick_vals)
        
        d_formatted <- format(as.Date(quarterly_dates), "%Y-%m")
        data_year <- trends_quarterly_list_sizes_age_sex() %>%
          #filter(date %in% quarterly_dates) %>%
          mutate(list_size_adj = ifelse(sex == "Female", -abs(list_size), abs(list_size)))
        
        # male / female subsets
        male_data <- data_year %>% filter(sex == "Male")
        female_data <- data_year %>% filter(sex == "Female")
        
        
        # Add female trace (single color) max date
        plot <- plot %>%
          add_trace(
            data = female_data %>% 
              filter(date == max(date, na.rm = TRUE)),
            x = ~list_size_adj,
            y = ~age_group,
            name = paste0("Female ", max(d_formatted)),
            type = "bar",
            orientation = "h",
            marker = list(color = "#9B4393"),
            width = 0.8,
            hovertext = ~absval,
            opacity = 0.8,
            hovertemplate = paste0(
              "Year: ", max(d_formatted),
              "<br>Sex: Female",
              "<br>Age: %{y}",
              "<br>Count: %{hovertext}"
            )
          )
        # Add female trace (single color) min date
        plot <- plot %>%
          add_trace(
            data = female_data %>% 
              filter(date == min(date, na.rm = TRUE)),
            x = ~list_size_adj,
            y = ~age_group,
            name = paste0("Female ", min(d_formatted, na.rm = TRUE)),
            type = "bar",
            orientation = "h",
            marker = list(color = "#E394D3"),
            width = .4,
            hovertext = ~absval,
            opacity = 0.9,
            hovertemplate = paste0(
              "Year: ", min(d_formatted),
              "<br>Sex: Female",
              "<br>Age: %{y}",
              "<br>Count: %{hovertext}"
            )
          )
        # Add male trace (single color)
        plot <- plot %>%
          add_trace(
            data = male_data %>%
              filter(date == max(date, na.rm = TRUE)),
            x = ~list_size_adj,
            y = ~age_group,
            name = paste0("Male ", max(d_formatted)),
            type = "bar",
            orientation = "h",
            width = 0.8,
            marker = list(color = "#3F3685"),
            hovertext = ~absval,
            opacity = 0.8,
            hovertemplate = paste0(
              "Year: ", max(d_formatted),
              "<br>Sex: Male",
              "<br>Age: %{y}",
              "<br>Count: %{hovertext}"
            )
          )
        # Add male trace (single color) min date
        plot <- plot %>%
          add_trace(
            data = male_data %>%
              filter(date == min(date, na.rm = TRUE)),
            x = ~list_size_adj,
            y = ~age_group,
            name = paste0("Male ", min(d_formatted)),
            type = "bar",
            orientation = "h",
            marker = list(color = "#8A7AE0"),
            width = .4,
            hovertext = ~absval,
            opacity = 0.9,
            hovertemplate = paste0(
              "Year: ", min(d_formatted),
              "<br>Sex: Male",
              "<br>Age: %{y}",
              "<br>Count: %{hovertext}"
            )
          )
        #}
        
        plot <- plot %>%
          layout(
            title = "Population Pyramid by Age, Sex, and Year",
            bargap = 1, 
            barmode = 'overlay',
            yaxis = list(
              title = list(text = HTML(paste0("Age group")),
                           standoff = 2L),
              categoryorder = "array",
              categoryarray = rev(unique(trends_annual_list_sizes_age_sex()$age_group)),
              autorange="reversed"
            ),
            xaxis = list(
              title = "Patient count",
              tickvals = tick_vals,
              ticktext = tick_text,
              zeroline = TRUE,
              zerolinewidth = 1
            ),
            font = list(family = 'Arial, sans-serif'),
            margin = list(pad = 4, t = 50, r = 30),
            legend = list(title = list(text = "Sex / Year"))
          ) %>%
          config(displaylogo = FALSE)
        
        plot
    
  }
})

# data download
output$trends_change_age_sex_table <- DT::renderDataTable({
  if (input$time_period_trend_age_sex == "Annual") {
    DT::datatable(trends_annual_list_sizes_age_sex() %>%
                    select(-c(list_size, area)) %>%
                    rename("list_size" = "absval") %>%
                    janitor::clean_names(case = "title"), style = "bootstrap",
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
  } else if (input$time_period_trend_age_sex == "Quarterly") {
    DT::datatable(trends_quarterly_list_sizes_age_sex() %>%
                    select(-c(list_size, area)) %>%
                    rename("list_size" = "absval") %>%
                    janitor::clean_names(case = "title"), style = "bootstrap",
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

output$trends_change_age_sex_download <- downloadHandler(
  filename = function()
  {
    if (input$time_period_trend_age_sex == "Annual" & input$area_type_trend_age_sex == "Scotland") {
      # Write the dataset to the `file` that will be downloaded
      paste0("listsize_annual_change_Scotland_", quarter, ".xlsx")
    } else if (input$time_period_trend_age_sex == "Quarterly"& input$area_type_trend_age_sex == "Scotland"){
      # Write the dataset to the `file` that will be downloaded
      paste0("listsize_quarter_change_Scotland_", quarter, ".xlsx")
    } else if (input$time_period_trend_age_sex == "Annual" & input$area_type_trend_age_sex != "Scotland"){
      paste0("listsize_annual_change_", input$conditional_filter_1_trends_age_sex,"_",
             quarter, ".xlsx")
    } else if (input$time_period_trend_age_sex == "Quarterly" & input$area_type_trend_age_sex != "Scotland"){
      paste0("listsize_quarter_change_", input$conditional_filter_1_trends_age_sex,"_",
             quarter, ".xlsx")
    }
  },
  content = function(file) {
    if (input$time_period_trend_age_sex == "Annual") {
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(trends_annual_list_sizes_age_sex(), file)
    } else if (input$time_period_trend_age_sex == "Quarterly"){
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(trends_quarterly_list_sizes_age_sex(), file)
    }
  }
)

##This next bit of code is to render the dynamic text for the
#conditional boxes.
c_b_1_as <- reactive({
  ifelse (input$area_type_trend_age_sex == "Scotland",
          'This box can be used to select a specific
          health board, HSCP, cluster, or general
          practice if you select one of these in the
          box above.',
          paste0('This box can be used to select which
                 specific ', input$area_type_trend_age_sex,
                 ' you want to view data for.')
  )})

output$conditional_button_1_as_text <- renderText(c_b_1_as())