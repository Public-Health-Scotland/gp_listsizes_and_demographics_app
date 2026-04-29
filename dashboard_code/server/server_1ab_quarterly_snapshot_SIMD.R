# Filters ----

## UI filters ----
output$conditional_filter_1_simd <- renderUI({
  if(input$geographical_area_simd == "Scotland")
    shinyjs::delay(0, disable("conditional_filter_1_simd"))
  selectizeInput(
    "conditional_filter_1_simd",
    HTML(ifelse(input$geographical_area_simd == "Scotland", 
                paste(""),
                paste(input$geographical_area_simd, "<b> 1 (mandatory)</b>"))),
    choices = (NULL)  # Will show N/A if filter is bugged
  ) # end of selectizeInput
})

output$conditional_button_1_simd <- renderUI({
  if(input$geographical_area_simd == "Scotland")
    disable("conditional_button_1_simd")
  actionButton(
    "practice_1_info",
    label = "",
    icon = icon("info"),
    class = "down",
    style = "margin-left: -20px;")
})

output$conditional_filter_2_simd <- renderUI({
  if(input$select_metric_simd == "Count" | input$geographical_area_simd == "Scotland")
    shinyjs::delay(0, disable("conditional_filter_2_simd"))
  selectizeInput(
    "conditional_filter_2_simd",
    HTML(ifelse(input$select_metric_simd == "Count" | input$geographical_area_simd == "Scotland", 
                paste(""),
                paste(input$geographical_area_simd, "<b> 2 (optional)</b>"))),
    choices = (NULL)  #Will show N/A if filter is bugged
  ) # end of selectizeInput
})

output$conditional_button_2_simd <- renderUI({
  if(input$select_metric_simd == "Count" | input$geographical_area_simd == "Scotland")
    shinyjs::disable("conditional_button_2_simd")
  actionButton(
    "practice_2_info",
    label = "",
    icon = icon("info"),
    class = "down",
    style = "margin-left: -20px;")
})

## Render filters ----
# Observe the "Type" input and update the list in the "Location" input based on this type

observeEvent(input$geographical_area_simd, {
  if(input$geographical_area_simd == "Scotland"){
    shinyjs::disable("conditional_filter_1_simd")
  } else if(input$geographical_area_simd == "Health Board")
  {updateSelectizeInput(inputId = "conditional_filter_1_simd", choices = sort(unique(hb_simd$hb_name)))
  } else if (input$geographical_area_simd == "HSCP")
  {updateSelectizeInput(inputId = "conditional_filter_1_simd", choices = sort(unique(hscp_simd$hscp_name)))
  } else if (input$geographical_area_simd == "Cluster")
  {updateSelectizeInput(inputId = "conditional_filter_1_simd", choices = sort(unique(cluster_simd$cluster)))
  } else if (input$geographical_area_simd == "Practice")
  {updateSelectizeInput(inputId = "conditional_filter_1_simd", choices = sort(unique(practice_simd$practice_code_name)))
  }
})

observeEvent(input$geographical_area_simd, {
  if(input$select_metric_simd == "Count" | input$geographical_area_simd == "Scotland"){
    shinyjs::disable("conditional_filter_2_simd")
  } else if(input$geographical_area_simd == "Health Board")
  {updateSelectizeInput(inputId = "conditional_filter_2_simd", choices = c("", sort(unique(hb_simd$hb_name))))
  } else if (input$geographical_area_simd == "HSCP")
  {updateSelectizeInput(inputId = "conditional_filter_2_simd", choices = c("", sort(unique(hscp_simd$hscp_name))))
  } else if (input$geographical_area_simd == "Cluster")
  {updateSelectizeInput(inputId = "conditional_filter_2_simd", choices = c("", sort(unique(cluster_simd$cluster))))
  } else if (input$geographical_area_simd == "Practice")
  {updateSelectizeInput(inputId = "conditional_filter_2_simd", choices = c("", sort(unique(practice_simd$practice_code_name))))
  }
})

observeEvent(input$select_metric_simd, {
  if(input$geographical_area_simd == "Health Board" & input$select_metric_simd == "Proportion")
  {updateSelectizeInput(inputId = "conditional_filter_2_simd", choices = c("", sort(unique(hb_simd$hb_name))))
  } else if (input$geographical_area_simd == "HSCP" & input$select_metric_simd == "Proportion")
  {updateSelectizeInput(inputId = "conditional_filter_2_simd", choices = c("", sort(unique(hscp_simd$hscp_name))))
  } else if (input$geographical_area_simd == "Cluster" & input$select_metric_simd == "Proportion")
  {updateSelectizeInput(inputId = "conditional_filter_2_simd", choices = c("", sort(unique(cluster_simd$cluster))))
  } else if (input$geographical_area_simd == "Practice" & input$select_metric_simd == "Proportion")
  {updateSelectizeInput(inputId = "conditional_filter_2_simd", choices = c("", sort(unique(practice_simd$practice_code_name))))
  }
})

# Info box ----

## Area info ----
area_info_simd <- reactive({
  if(input$geographical_area_simd == "Practice"){
    practice_details <- practice_details %>%
      filter(practice_code_name == input$conditional_filter_1_simd)}
  else if(input$geographical_area_simd == "Cluster"){
    cluster_details <- cluster_details %>%
      select(-c(practice_code, practice_name)) %>%
      unique() %>%
      filter(cluster == input$conditional_filter_1_simd)
  }
  else if(input$geographical_area_simd == "HSCP"){
    hscp_details <- hscp_details %>%
      filter(hscp_name == input$conditional_filter_1_simd)}
  else if(input$geographical_area_simd == "Health Board"){
    hb_details <- hb_details %>%
      filter(hb_name == input$conditional_filter_1_simd)}
})

## Info box output

output$info_area_simd <- renderInfoBox({
  infoBox(
    title= tags$p(icon("circle-info"), HTML(paste0("Area info <br>"))),
    HTML(if(input$geographical_area_simd == "Practice"){paste0("<br><b>", area_info_simd()$practice_code_name,"</b><br>",
                                                             area_info_simd()$address_line2, "<br>",
                                                             area_info_simd()$address_line3, " ", area_info_simd()$postcode, "<br>",
                                                             area_info_simd()$telephone, "<br><br>",
                                                             "Cluster: ", area_info_simd()$cluster,"<br>",
                                                             "HSCP: ", area_info_simd()$hscp_name, "<br>",
                                                             "NHS Board: ", area_info_simd()$hb_name, "<br>"
    )}
    else if(input$geographical_area_simd == "Cluster"){paste0("<br><b>", area_info_simd()$cluster,"</b><br>",
                                                            #"Practices: ", area_info_simd()$practice_code_name, "<br>",
                                                            "HSCP: ", area_info_simd()$hscp_name, "<br>",
                                                            "NHS Board: ", area_info_simd()$hb_name, "<br>")}
    else if(input$geographical_area_simd == "HSCP"){paste0("<br><b>", area_info_simd()$hscp_name,"</b><br>",
                                                         "NHS Board: ", area_info_simd()$hb_name, "<br>")}
    else if(input$geographical_area_simd == "Health Board"){paste0("<br><b>", area_info_simd()$hb_name,"</b><br>")}
    else if(input$geographical_area_simd == "Scotland"){paste0("Scotland")}
    ))
})


output$simd_top15 <- renderInfoBox({
  infoBox(title= HTML(ifelse(input$geographical_area_simd == "Scotland",
                      paste0("Patients in Scotland's 15% most deprived areas ", input$geographical_area_simd, "<br>"),
                      paste0("Patients in Scotland's 15% most deprived areas ", input$conditional_filter_1_simd, "<br>"))),
          HTML(paste0("Patient Count: ", prettyNum(simd15_data()$top15_simd, big.mark=","), "<br>",
                      "Proportion of population: ", round(simd15_data()$prop, 1), "%"))
  )
})

### Reactive data
simd15_data <- reactive({
  if (input$geographical_area_simd == "Scotland") {
    
    top15_scotland
  }
  else if (input$geographical_area_simd == "Health Board") {
    
    top15_hb <- top15_hb %>%
      filter(hb_name == input$conditional_filter_1_simd)
    
  } else if (input$geographical_area_simd == "HSCP") {
    
    top15_hscp <- top15_hscp %>%
      filter(hscp_name == input$conditional_filter_1_simd)
    
  } else if (input$geographical_area_simd == "Cluster") {
    
    top15_cluster <- top15_cluster %>%
      filter(cluster == input$conditional_filter_1_simd)
    
  } else if (input$geographical_area_simd == "Practice") {
    
    top15_practice <- top15_practice %>%
      filter(practice_code_name == input$conditional_filter_1_simd)
  }
})

# SIMD Data Wrangling (Count)

simd_count <- reactive({
  if(input$geographical_area_simd == "Scotland"){
    
    scotland_simd %>%
      mutate(name = "Scotland",
             area = "Scotland")
    
  } else if (input$geographical_area_simd == "Health Board") {
    
    hb_simd <- hb_simd %>%
      filter(hb_name == input$conditional_filter_1_simd) %>%
      mutate(`name` = `hb_name`) %>%#unified name for plots
      rename("Health Board Code" = "hb_code",
             "Health Board Name" = "hb_name")
    
  } else if (input$geographical_area_simd == "HSCP") {
    
    hscp_simd <- hscp_simd %>%
        filter(hscp_name == input$conditional_filter_1_simd) %>%
        mutate(`name` = `hscp_name`) #unified name for plots
    
  } else if (input$geographical_area_simd == "Cluster") {
    
    cluster_simd <- cluster_simd %>%
      filter(cluster == input$conditional_filter_1_simd) %>%
      mutate(`name` = `cluster`) #unified name for plots
    
  } else if (input$geographical_area_simd == "Practice") {
    
    practice_simd <- practice_simd %>%
      filter(practice_code_name == input$conditional_filter_1_simd) %>%
      mutate(`name` = `practice_code_name`) %>% #unified name for plots
      select(-practice_code)
  }
})

# SIMD Data Wrangling (Proportion)

simd_rate <- reactive({
  if(input$geographical_area_simd == "Scotland"){
    
    scotland_simd %>%
      mutate(name = "Scotland",
             proportion = round(proportion, 2),
             area = "Scotland")
    
  } else if (input$geographical_area_simd == "Health Board") {
    
    hb_simd <- hb_simd %>%
      filter(hb_name == input$conditional_filter_1_simd | hb_name == input$conditional_filter_2_simd) %>%
      mutate(`name` = `hb_name`,
             proportion = round(proportion, 2)) %>% #unified name for plots 
      rename("Health Board Code" = "hb_code",
             "Health Board Name" = "hb_name")
    
  } else if (input$geographical_area_simd == "HSCP") {
    
    hscp_simd <- hscp_simd %>%
      filter(hscp_name == input$conditional_filter_1_simd | hscp_name == input$conditional_filter_2_simd) %>%
      mutate(`name` = `hscp_name`,
             proportion = round(proportion, 2)) #unified name for plots
    
  } else if (input$geographical_area_simd == "Cluster") {
    
    cluster_simd <- cluster_simd %>%
      filter(cluster == input$conditional_filter_1_simd | cluster == input$conditional_filter_2_simd) %>%
      mutate(`name` = `cluster`,
             proportion = round(proportion, 2)) #unified name for plots
    
  } else if (input$geographical_area_simd == "Practice") {
    
    practice_simd <- practice_simd %>%
      filter(practice_code_name == input$conditional_filter_1_simd | practice_code_name == input$conditional_filter_2_simd) %>%
      mutate(`name` = `practice_code_name`,
             proportion = round(proportion, 2)) %>% #unified name for plots
      select(-practice_code)
  }
})

# Create SIMD plots

output$simd_plot <- renderPlotly({

  if (input$select_metric_simd == "Count"){
    
    plot <- plot_ly(data = simd_count(), x=~`pat_simd2020_sc_decile`, y=~`list_size`, color = ~`Geography`,
                    textposition = 'none', type = "bar", orientation = "v",
                    colors = c("#3F3685"),
                    hovertemplate = paste(" : SIMD: %{x}<br>","Count: %{y}")) %>%
      #Layout
      layout(annotations = list(),
             title = paste0("SIMD (count) as at ", quarter_name),
             yaxis = list(title = "Patient count", rangemode="tozero", fixedrange=TRUE),
             xaxis = list(title = "SIMD", fixedrange=FALSE, tickangle = 0),
             font = list(family = 'Arial, sans-serif'), # Font
             margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
      config(displaylogo = F)
    
  } else if (input$select_metric_simd == "Proportion" & input$geographical_area_simd ==  "Scotland"){

    plot <- plot_ly(data = simd_rate(), x=~`pat_simd2020_sc_decile`, y=~`proportion`, color = ~`Geography`,
                    textposition = 'none', type = "bar", orientation = "v",
                    colors = c("#3F3685"),
                    hovertemplate = paste(" : SIMD: %{x}<br>","Proportion: %{y}")) %>%
      #Layout
      layout(annotations = list(),
             title = paste0("SIMD (proportion) as at ", quarter_name),
             yaxis = list(title = "Proportion (%)", rangemode="tozero", fixedrange=TRUE), 
             xaxis = list(title = "SIMD", fixedrange=FALSE, tickangle = 0),
             font = list(family = 'Arial, sans-serif'), # Font
             margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
      config(displaylogo = F)

  } else if (input$select_metric_simd == "Proportion" & input$geographical_area_simd !=  "Scotland" &  input$conditional_filter_2_simd ==  ""){

    plot <- plot_ly(data = simd_rate(), x=~`pat_simd2020_sc_decile`, y=~`proportion`, color=~`Geography`,
                    textposition = 'none', type = "bar", orientation = "v",
                    colors = c("#3F3685"),
                    hovertemplate = paste(" SIMD: %{x}<br>","Proportion: %{y}")) %>%
      #Layout
      layout(annotations = list(),
             title =  paste0("SIMD (proportion) as at ", quarter_name),
             barmode = "group",
             yaxis = list(title = "Proportion (%)", rangemode="tozero", fixedrange=TRUE),
             xaxis = list(title = "SIMD", fixedrange=FALSE, tickangle = 0),
             font = list(family = 'Arial, sans-serif'), # Font
             margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
      config(displaylogo = F)
    } else if (input$select_metric_simd == "Proportion" & input$geographical_area_simd !=  "Scotland"){
        
        plot <- plot_ly(data = simd_rate(), x=~`pat_simd2020_sc_decile`, y=~`proportion`, color=~`name`,
                        textposition = 'none', type = "bar", orientation = "v",
                        colors = c("#9B4393", "#3F3685"),
                        hovertemplate = paste(" SIMD: %{x}<br>","Proportion: %{y}")) %>%
          #Layout
          layout(annotations = list(),
                 title =  paste0("SIMD (proportion) as at ", quarter_name),
                 barmode = "group",
                 yaxis = list(title = "Proportion (%)", rangemode="tozero", fixedrange=TRUE),
                 xaxis = list(title = "SIMD", fixedrange=FALSE, tickangle = 0),
                 font = list(family = 'Arial, sans-serif'), # Font
                 margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
          config(displaylogo = F)
  }
})

# data download
output$qssimd_data <- DT::renderDataTable({
  if (input$select_metric_simd == "Count") {
    DT::datatable(simd_count() %>%
                    select(-c(proportion, name, Geography)) %>%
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
                    pageLength = 10,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  } else if (input$select_metric_simd == "Proportion") {
    DT::datatable(simd_rate() %>%
                    select(-c(list_size, name, Geography)) %>%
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
                    pageLength = 10,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  }
})

output$qssimd_download <- downloadHandler(
  filename = function(){
    # Proportion, not Scotland
    if (input$select_metric_simd == "Proportion" & input$geographical_area_simd !=  "Scotland") {
      # Write the dataset to the `file` that will be downloaded
      paste0("qs_", input$conditional_filter_1_simd,"_",
             input$conditional_filter_2_simd,
             "_simd_prop_", quarter, ".xlsx")
      # Proportion, Scotland
    } else if ((input$select_metric_simd == "Proportion" & input$geographical_area_simd ==  "Scotland")){
      paste0("qs_scotland_simd_prop_", quarter, ".xlsx")
      # Count, not Scotland
    } else if (input$select_metric_simd == "Count" & input$geographical_area_simd !=  "Scotland"){
      # Write the dataset to the `file` that will be downloaded
      paste0("qs_", input$conditional_filter_1_simd,
             "_simd_count_", quarter, ".xlsx")
      # Count, Scotland
    } else if (input$select_metric_simd == "Count" & input$geographical_area_simd ==  "Scotland"){
      # Write the dataset to the `file` that will be downloaded
      paste0("qs_scotland_simd_count_", quarter, ".xlsx")
    }
  },
  content = function(file) {
    if (input$select_metric_simd == "Count") {
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(simd_count(), file)
    } else if (input$select_metric_simd == "Proportion"){
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(simd_rate(), file)
    }
  }
)


##This next section of code is used to render the text that will be used in the
#conditional information button pop-ups.
c_b_1_simd <- reactive({
  ifelse (input$geographical_area_simd == "Scotland",
          'This box can be used to select a specific
          health board, HSCP, cluster, or general
          practice if you select one of these in the
          box above.',
          paste0('This box can be used to select which
                 specific ', input$geographical_area_simd,
                 ' you want to view data for.')
  )})

output$conditional_button_1_simd_text <- renderText(c_b_1_simd())

c_b_2_simd <- reactive({
  ifelse (input$geographical_area_simd == "Scotland",
          'This box can be used to select a second specific
          health board, HSCP, cluster, or general
          practice if you select one of these in the
          geographical area box above, and "proportion" in the
          metric box.',
          paste0('This box can be used to select which
                 specific ', input$geographical_area_simd,
                 ' you want to view data for.')
  )})

output$conditional_button_2_simd_text <- renderText(c_b_2_simd())
