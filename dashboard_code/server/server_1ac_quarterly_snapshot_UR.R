
# Filters ----

## UI Conditional 1 ----
output$conditional_filter_1_ur <- renderUI({
  if(input$geographical_area_ur == "Scotland")
    shinyjs::delay(0, disable("conditional_filter_1_ur"))
  selectizeInput(
    "conditional_filter_1_ur",
    HTML(ifelse(input$geographical_area_ur == "Scotland", 
                paste(""),
                paste(input$geographical_area_ur, "<b> 1 (mandatory)</b>"))),
    choices = (NULL)  # Will show N/A if filter is bugged
  ) # end of selectizeInput
})

output$conditional_button_1_ur <- renderUI({
  if(input$geographical_area_ur == "Scotland")
    shinyjs::disable("conditional_button_1_ur")
  actionButton(
    "practice_1_info",
    label = "",
    icon = icon("info"),
    class = "down",
    style = "margin-left: -20px;")
})

## UI Conditional 2 ----
output$conditional_filter_2_ur <- renderUI({
  if(input$select_metric_ur == "Count" | input$geographical_area_ur == "Scotland")
    shinyjs::delay(0, disable("conditional_filter_2_ur"))
  selectizeInput(
    "conditional_filter_2_ur",
    HTML(ifelse(input$select_metric_ur == "Count" | input$geographical_area_ur == "Scotland", 
                paste(""),
                paste(input$geographical_area_ur, "<b> 2 (optional)</b>"))),
    choices = (NULL)  #Will show N/A if filter is bugged
  ) # end of selectizeInput
})

output$conditional_button_2_ur <- renderUI({
  if(input$select_metric_ur == "Count" | input$geographical_area_ur == "Scotland")
    shinyjs::disable("conditional_button_2_ur")
  actionButton(
    "practice_2_info",
    label = "",
    icon = icon("info"),
    class = "down",
    style = "margin-left: -20px;")
})

## Render filters ----
# Observe the "Type" input and update the list in the "Location" input based on this type

observeEvent(input$geographical_area_ur, {
  if(input$geographical_area_ur == "Scotland"){
    shinyjs::disable("conditional_filter_1_ur")
  } else if(input$geographical_area_ur == "Health Board")
  {updateSelectizeInput(inputId = "conditional_filter_1_ur", choices = sort(unique(hb_ur$hb_name)))
  } else if (input$geographical_area_ur == "HSCP")
  {updateSelectizeInput(inputId = "conditional_filter_1_ur", choices = sort(unique(hscp_ur$hscp_name)))
  } else if (input$geographical_area_ur == "Cluster")
  {updateSelectizeInput(inputId = "conditional_filter_1_ur", choices = sort(unique(cluster_ur$cluster)))
  } else if (input$geographical_area_ur == "Practice")
  {updateSelectizeInput(inputId = "conditional_filter_1_ur", choices = sort(unique(practice_ur$practice_code_name)))
  }
})

observeEvent(input$geographical_area_ur, {
  if(input$select_metric_ur == "Count" | input$geographical_area_ur == "Scotland"){
    shinyjs::disable("conditional_filter_2_ur")
  } else if(input$geographical_area_ur == "Health Board")
  {updateSelectizeInput(inputId = "conditional_filter_2_ur", choices = c("", sort(unique(hb_ur$hb_name))))
  } else if (input$geographical_area_ur == "HSCP")
  {updateSelectizeInput(inputId = "conditional_filter_2_ur", choices = c("", sort(unique(hscp_ur$hscp_name))))
  } else if (input$geographical_area_ur == "Cluster")
  {updateSelectizeInput(inputId = "conditional_filter_2_ur", choices = c("", sort(unique(cluster_ur$cluster))))
  } else if (input$geographical_area_ur == "Practice")
  {updateSelectizeInput(inputId = "conditional_filter_2_ur", choices = c("", sort(unique(practice_ur$practice_code_name))))
  }
})

observeEvent(input$select_metric_ur, {
  if(input$geographical_area_ur == "Health Board" & input$select_metric_ur == "Proportion")
  {updateSelectizeInput(inputId = "conditional_filter_2_ur", choices = c("", sort(unique(hb_ur$hb_name))))
  } else if (input$geographical_area_ur == "HSCP" & input$select_metric_ur == "Proportion")
  {updateSelectizeInput(inputId = "conditional_filter_2_ur", choices = c("", sort(unique(hscp_ur$hscp_name))))
  } else if (input$geographical_area_ur == "Cluster" & input$select_metric_ur == "Proportion")
  {updateSelectizeInput(inputId = "conditional_filter_2_ur", choices = c("", sort(unique(cluster_ur$cluster))))
  } else if (input$geographical_area_ur == "Practice" & input$select_metric_ur == "Proportion")
  {updateSelectizeInput(inputId = "conditional_filter_2_ur", choices = c("", sort(unique(practice_ur$practice_code_name))))
  }
})

# Info box ----

## Area info ----

### Reactive data
area_info_ur <- reactive({
  if(input$geographical_area_ur == "Practice"){
    practice_details <- practice_details %>%
      filter(practice_code_name == input$conditional_filter_1_ur)}
  else if(input$geographical_area_ur == "Cluster"){
    cluster_details <- cluster_details %>%
      select(-c(practice_code, practice_name)) %>%
      unique() %>%
      filter(cluster == input$conditional_filter_1_ur) 
    #%>%
    #  unite(practice_code_name, c(practice_code, practice_name), sep = " - ", remove = TRUE)
  }
  else if(input$geographical_area_ur == "HSCP"){
    hscp_details <- hscp_details %>%
      filter(hscp_name == input$conditional_filter_1_ur)}
  else if(input$geographical_area_ur == "Health Board"){
    hb_details <- hb_details %>%
      filter(hb_name == input$conditional_filter_1_ur)}
})


### Render info box
output$info_area_ur <- renderInfoBox({
  infoBox(
    title= tags$p(icon("circle-info"), HTML(paste0("Area info <br>"))),
    HTML(if(input$geographical_area_ur == "Practice"){paste0("<br><b>", area_info_ur()$practice_code_name,"</b><br>",
                                                             area_info_ur()$address_line2, "<br>",
                                                             area_info_ur()$address_line3, " ", area_info_ur()$postcode, "<br>",
                                                             area_info_ur()$telephone, "<br><br>",
                                                             "Cluster: ", area_info_ur()$cluster,"<br>",
                                                             "HSCP: ", area_info_ur()$hscp_name, "<br>",
                                                             "NHS Board: ", area_info_ur()$hb_name, "<br>"
    )}
    else if(input$geographical_area_ur == "Cluster"){paste0("<br><b>", area_info_ur()$cluster,"</b><br>",
                                                            #"Practices: ", area_info_ur()$practice_code_name, "<br>",
                                                            "HSCP: ", area_info_ur()$hscp_name, "<br>",
                                                            "NHS Board: ", area_info_ur()$hb_name, "<br>")}
    else if(input$geographical_area_ur == "HSCP"){paste0("<br><b>", area_info_ur()$hscp_name,"</b><br>",
                                                         "NHS Board: ", area_info_ur()$hb_name, "<br>")}
    else if(input$geographical_area_ur == "Health Board"){paste0("<br><b>", area_info_ur()$hb_name,"</b><br>")}
    else if(input$geographical_area_ur == "Scotland"){paste0("Scotland")}
    ))
})

# Data Wrangling (Count) ----

ur_count <- reactive({
  if(input$geographical_area_ur == "Scotland"){
    
    scotland_ur %>%
      mutate(name = "Scotland",
             area = "Scotland")
    
  } else if (input$geographical_area_ur == "Health Board") {
    
    hb_ur <- hb_ur %>%
      filter(hb_name == input$conditional_filter_1_ur) %>%
      mutate(`name` = `hb_name`) %>% #unified name for plots
      rename("Health Board Code" = "hb_code",
             "Health Board Name" = "hb_name")
  } else if (input$geographical_area_ur == "HSCP") {
    
    hscp_ur <- hscp_ur %>%
      filter(hscp_name == input$conditional_filter_1_ur) %>%
      mutate(`name` = `hscp_name`) #unified name for plots
    
  } else if (input$geographical_area_ur == "Cluster") {
    
    cluster_ur <- cluster_ur %>%
      filter(cluster == input$conditional_filter_1_ur) %>%
      mutate(`name` = `cluster`) #unified name for plots
    
  } else if (input$geographical_area_ur == "Practice") {
    
    practice_ur <- practice_ur %>%
      filter(practice_code_name == input$conditional_filter_1_ur) %>%
      mutate(`name` = `practice_code_name`) %>%#unified name for plots
      select(-practice_code)
  }
})

# Data Wrangling (Proportion) ----

ur_rate <- reactive({
  if(input$geographical_area_ur == "Scotland"){
    
    scotland_ur %>%
      mutate(name = "Scotland",
             proportion = round(proportion, 2),
             area = "Scotland")
    
  } else if (input$geographical_area_ur == "Health Board") {
    
    hb_ur <- hb_ur %>%
      filter(hb_name == input$conditional_filter_1_ur | hb_name == input$conditional_filter_2_ur) %>%
      mutate(`name` = `hb_name`,
             proportion = round(proportion, 2)) %>%#unified name for plots
      rename("Health Board Code" = "hb_code",
             "Health Board Name" = "hb_name")
    
  } else if (input$geographical_area_ur == "HSCP") {
    
    hscp_ur <- hscp_ur %>%
      filter(hscp_name == input$conditional_filter_1_ur | hscp_name == input$conditional_filter_2_ur) %>%
      mutate(`name` = `hscp_name`,
             proportion = round(proportion, 2)) #unified name for plots
    
  } else if (input$geographical_area_ur == "Cluster") {
    
    cluster_ur <- cluster_ur %>%
      filter(cluster == input$conditional_filter_1_ur | cluster == input$conditional_filter_2_ur) %>%
      mutate(`name` = `cluster`,
             proportion = round(proportion, 2)) #unified name for plots
    
  } else if (input$geographical_area_ur == "Practice") {
    
    practice_ur <- practice_ur %>%
      filter(practice_code_name == input$conditional_filter_1_ur | practice_code_name == input$conditional_filter_2_ur) %>%
      mutate(`name` = `practice_code_name`,
             proportion = round(proportion, 2)) %>% #unified name for plots
      select(-practice_code)
  }
})

# Urban/Rural plots ----

output$ur_plot <- renderPlotly({
  
  if (input$select_metric_ur == "Count"){
    
    plot <- plot_ly(data = ur_count(), x=~`pat_ur8_2022`, y=~`list_size`, color = ~`Geography`,
                    textposition = 'none', type = "bar", orientation = "v",
                    colors = c("#3F3685"),
                    hovertemplate = paste(" : UR Classification: %{x}<br>","Count: %{y}")) %>%
      #Layout
      layout(annotations = list(),
             title = paste0("Urban Rural Classification (count) as at ", quarter_name),
             yaxis = list(title = "Patient Count", rangemode="tozero", fixedrange=TRUE),
             xaxis = list(title = "Urban/Rural Classification", fixedrange=FALSE, tickangle = 0),
             font = list(family = 'Arial, sans-serif'), # Font
             margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
      config(displaylogo = F)
    
  } else if (input$select_metric_ur == "Proportion" & input$geographical_area_ur ==  "Scotland"){
    
    plot <- plot_ly(data = ur_rate(), x=~`pat_ur8_2022`, y=~`proportion`, color = ~`Geography`,
                    textposition = 'none', type = "bar", orientation = "v",
                    colors = c("#3F3685"),
                    hovertemplate = paste(" : UR Classification: %{x}<br>","Proportion: %{y}")) %>%
      #Layout
      layout(annotations = list(),
             title = paste0("Urban Rural Classification (proportion) as at ", quarter_name),
             yaxis = list(title = "Proportion (%)", rangemode="tozero", fixedrange=TRUE),
             xaxis = list(title = "Urban/Rural Classification", fixedrange=FALSE, tickangle = 0),
             font = list(family = 'Arial, sans-serif'), # Font
             margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
      config(displaylogo = F)
    
  } else if (input$select_metric_ur == "Proportion" & input$geographical_area_ur !=  "Scotland" & input$conditional_filter_2_ur ==  ""){
    
    plot <- plot_ly(data = ur_rate(), x=~`pat_ur8_2022`, y=~`proportion`, color=~`Geography`,
                    textposition = 'none', type = "bar", orientation = "v",
                    colors = c("#3F3685"),
                    hovertemplate = paste(" UR Classification: %{x}<br>","Proportion: %{y}")) %>%
      #Layout
      layout(annotations = list(),
             title = paste0("Urban Rural Classification (proportion) as at ", quarter_name),
             barmode = "group",
             yaxis = list(title = "Proportion (%)", rangemode="tozero", fixedrange=TRUE),
             xaxis = list(title = "Urban/Rural Classification", fixedrange=FALSE, tickangle = 0),
             font = list(family = 'Arial, sans-serif'), # Font
             margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
      config(displaylogo = F)
    
  } else if (input$select_metric_ur == "Proportion" & input$geographical_area_ur != "Scotland"){
    
    plot <- plot_ly(data = ur_rate(), x=~`pat_ur8_2022`, y=~`proportion`, color=~`name`,
                    textposition = 'none', type = "bar", orientation = "v",
                    colors = c("#9B4393", "#3F3685"),
                    hovertemplate = paste(" UR Classification: %{x}<br>","Proportion: %{y}")) %>%
      #Layout
      layout(annotations = list(),
             title = paste0("Urban Rural Classification (proportion) as at ", quarter_name),
             barmode = "group", 
             yaxis = list(title = "Proportion (%)", rangemode="tozero", fixedrange=TRUE),
             xaxis = list(title = "Urban/Rural Classification", fixedrange=FALSE, tickangle = 0),
             font = list(family = 'Arial, sans-serif'), # Font
             margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
      config(displaylogo = F)
  }
})

# Data Download ----
output$qsur_data <- DT::renderDataTable({
  if (input$select_metric_ur == "Count") {
    DT::datatable(ur_count() %>%
                    select(-c(proportion, name, Geography)) %>%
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
                    pageLength = 10,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  } else if (input$select_metric_ur == "Proportion") {
    DT::datatable(ur_rate() %>%
                  select(-c(list_size, name, Geography)) %>%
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
                    pageLength = 10,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  }
})

output$qsur_download <- downloadHandler(
  filename = function(){
    # Proportion, not Scotland
    if (input$select_metric_ur == "Proportion" & input$geographical_area_ur !=  "Scotland") {
      # Write the dataset to the `file` that will be downloaded
      paste0("qs_", input$conditional_filter_1_ur,"_",
             input$conditional_filter_2_ur,
             "_UR_prop_", quarter, ".xlsx")
      # Proportion, Scotland
    } else if ((input$select_metric_ur == "Proportion" & input$geographical_area_ur ==  "Scotland")){
      paste0("qs_scotland_UR_prop_", quarter, ".xlsx")
      # Count, not Scotland
    } else if (input$select_metric_ur == "Count" & input$geographical_area_ur !=  "Scotland"){
      # Write the dataset to the `file` that will be downloaded
      paste0("qs_", input$conditional_filter_1_ur,
             "_UR_count_", quarter, ".xlsx")
      # Count, Scotland
    } else if (input$select_metric_ur == "Count" & input$geographical_area_ur ==  "Scotland"){
      # Write the dataset to the `file` that will be downloaded
      paste0("qs_scotland_UR_count_", quarter, ".xlsx")
    }
  },
  content = function(file) {
    if (input$select_metric_ur == "Count") {
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(ur_count(), file)
    } else if (input$select_metric_ur == "Proportion"){
      # Write the dataset to the `file` that will be downloaded
      write.xlsx(ur_rate(), file)
    }
  }
)

# Info buttons ----

##This next section of code is used to render the text that will be used in the
#conditional information button pop-ups.
c_b_1_ur <- reactive({
  ifelse (input$geographical_area_ur == "Scotland",
          'This box can be used to select a specific
          health board, HSCP, cluster, or general
          practice if you select one of these in the
          box above.',
          paste0('This box can be used to select which
                 specific ', input$geographical_area_ur,
                 ' you want to view data for.')
  )})

output$conditional_button_1_ur_text <- renderText(c_b_1_ur())

c_b_2_ur <- reactive({
  ifelse (input$geographical_area_ur == "Scotland",
          'This box can be used to select a second specific
          health board, HSCP, cluster, or general
          practice if you select one of these in the
          geographical area box above, and "proportion" in the
          metric box.',
          paste0('This box can be used to select which
                 specific ', input$geographical_area_ur,
                 ' you want to view data for.')
  )})

output$conditional_button_2_ur_text <- renderText(c_b_2_ur())
