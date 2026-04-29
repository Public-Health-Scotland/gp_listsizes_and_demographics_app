

# Filters ----

## UI Conditional 1 ----
output$conditional_filter_1_rp <- renderUI({
  if(input$geographical_area_rp == "Scotland")
    shinyjs::delay(0, disable("conditional_filter_1_rp")) 
  selectizeInput(
    "conditional_filter_1_rp",
    HTML(ifelse(input$geographical_area_rp == "Scotland", 
                paste(""),
                paste(input$geographical_area_rp, "<b> 1 (mandatory)</b>"))),
    choices = (NULL)  # Will show N/A if filter is bugged
    ) # end of selectizeInput
})

## UI Conditional 2 ----
output$conditional_filter_2_rp <- renderUI({
  if(input$select_metric_rp == "Count" | input$geographical_area_rp == "Scotland")
    shinyjs::delay(0, disable("conditional_filter_2_rp"))
  selectizeInput(
    "conditional_filter_2_rp",
    HTML(ifelse(input$select_metric_rp == "Count" | input$geographical_area_rp == "Scotland", 
                paste(""),
                paste(input$geographical_area_rp, "<b> 2 (optional)</b>"))),
    choices = (NULL)  #Will show N/A if filter is bugged
  ) # end of selectizeInput
})

output$conditional_button_2_rp <- renderUI({
  if(input$select_metric_rp == "Count" | input$geographical_area_rp == "Scotland")
    shinyjs::disable("conditional_button_2_rp")
  actionButton(
    "practice_2_info",
    label = "",
    icon = icon("info"),
    class = "down",
    style = "margin-left: -20px;")
})

## Area checkbox ----

output$add_areas <- renderUI({
  if(input$select_metric_rp == "Count")
    shinyjs::delay(0, disable("add_areas")) 
  checkboxGroupInput(inputId = "add_areas",
                   label = HTML(ifelse(input$select_metric_rp == "Count", 
                                       paste("Select Rate data to enable"),
                                       paste("Select Additional Geographies"))),
                   choiceNames = c("Scotland", "Health Board", "HSCP", "Cluster", "Practice"),
                   choiceValues = c("Scotland", "Health Board", "HSCP", "Cluster", "Practice")) # end of checkbox
})

## Render filters ----
# Observe the "Type" input and update the list in the "Location" input based on this type
observeEvent(input$geographical_area_rp, {
  if(input$geographical_area_rp == "Scotland"){
    shinyjs::disable("conditional_filter_1_rp")}
  else if(input$geographical_area_rp == "Health Board")
  {updateSelectizeInput(inputId = "conditional_filter_1_rp", choices = sort(unique(hb_list_sizes_rp$hb_name)))
  } else if (input$geographical_area_rp == "HSCP")
  {updateSelectizeInput(inputId = "conditional_filter_1_rp", choices = sort(unique(hscp_list_sizes_rp$hscp_name)))
  } else if (input$geographical_area_rp == "Cluster")
  {updateSelectizeInput(inputId = "conditional_filter_1_rp", choices = sort(unique(cluster_list_sizes_rp$cluster)))
  } else if (input$geographical_area_rp == "Practice")
  {updateSelectizeInput(inputId = "conditional_filter_1_rp", choices = sort(unique(practice_list_sizes_rp$practice_code_name)))
  }
})

observeEvent(input$geographical_area_rp, {
  if(input$select_metric_rp == "Count" | input$geographical_area_rp == "Scotland"){
    shinyjs::disable("conditional_filter_2_rp")} 
  else if(input$geographical_area_rp == "Health Board")
  {updateSelectizeInput(inputId = "conditional_filter_2_rp", choices = c("", sort(unique(hb_list_sizes_rp$hb_name))))
  } else if (input$geographical_area_rp == "HSCP")
  {updateSelectizeInput(inputId = "conditional_filter_2_rp", choices = c("", sort(unique(hscp_list_sizes_rp$hscp_name))))
  } else if (input$geographical_area_rp == "Cluster")
  {updateSelectizeInput(inputId = "conditional_filter_2_rp", choices = c("", sort(unique(cluster_list_sizes_rp$cluster))))
  } else if (input$geographical_area_rp == "Practice")
  {updateSelectizeInput(inputId = "conditional_filter_2_rp", choices = c("", sort(unique(practice_list_sizes_rp$practice_code_name))))
  }
})

observeEvent(input$select_metric_rp, {
  if(input$geographical_area_rp == "Health Board" & input$select_metric_rp == "Rate")
  {updateSelectizeInput(inputId = "conditional_filter_2_rp", choices = c("", sort(unique(hb_list_sizes_rp$hb_name))))
  } else if (input$geographical_area_rp == "HSCP" & input$select_metric_rp == "Rate")
  {updateSelectizeInput(inputId = "conditional_filter_2_rp", choices = c("", sort(unique(hscp_list_sizes_rp$hscp_name))))
  } else if (input$geographical_area_rp == "Cluster" & input$select_metric_rp == "Rate")
  {updateSelectizeInput(inputId = "conditional_filter_2_rp", choices = c("", sort(unique(cluster_list_sizes_rp$cluster))))
  } else if (input$geographical_area_rp == "Practice" & input$select_metric_rp == "Rate")
  {updateSelectizeInput(inputId = "conditional_filter_2_rp", choices = c("", sort(unique(practice_list_sizes_rp$practice_code_name))))
  }
})

# Observe type of data and enable buttons accordingly
observeEvent({input$select_metric_rp
            input$geographical_area_rp},{
   if(input$select_metric_rp == "Rate" & input$geographical_area_rp == "Scotland") {
    shinyjs::enable("add_areas")
    updateCheckboxGroupInput(inputId = "add_areas", 
                             choiceNames = c("Scotland"), 
                             choiceValues = c("Scotland"), 
                             selected = "Scotland")
  } else if(input$select_metric_rp == "Rate" & input$geographical_area_rp == "Health Board") {
    shinyjs::enable("add_areas")
    updateCheckboxGroupInput(inputId = "add_areas", 
                             choiceNames = c("Scotland", "Health Board"), 
                             choiceValues = c("Scotland", "Health Board"), 
                             selected = "Health Board")
  } else if(input$select_metric_rp == "Rate" & input$geographical_area_rp == "HSCP") {
    shinyjs::enable("add_areas")
    updateCheckboxGroupInput(inputId = "add_areas", 
                             choiceNames = c("Scotland", "Health Board", "HSCP"), 
                             choiceValues = c("Scotland", "Health Board", "HSCP"), 
                             selected = "HSCP")
  } else if(input$select_metric_rp == "Rate" & input$geographical_area_rp == "Cluster") {
    shinyjs::enable("add_areas")
    updateCheckboxGroupInput(inputId = "add_areas", 
                             choiceNames = c("Scotland", "Health Board", "HSCP", "Cluster"), 
                             choiceValues = c("Scotland", "Health Board", "HSCP", "Cluster"), 
                             selected = "Cluster")
  } else if (input$select_metric_rp == "Rate" & input$geographical_area_rp == "Practice") {
    shinyjs::enable("add_areas")
    updateCheckboxGroupInput(inputId = "add_areas", 
                             choiceNames = c("Scotland", "Health Board", "HSCP", "Cluster", "Practice"), 
                             choiceValues = c("Scotland", "Health Board", "HSCP", "Cluster", "Practice"), 
                             selected = "Practice")}
  })

# Info box ----

## Area info ----

### Render box
output$info_area_rp <- renderInfoBox({
  infoBox(,
          title= tags$p(icon("circle-info"), HTML(paste0("Area info <br>"))),
          value = HTML(if(input$geographical_area_rp == "Practice"){paste0("<br><b>", area_info_rp()$practice_code_name,"</b><br>",
                                                                   area_info_rp()$address_line2, "<br>",
                                                                   area_info_rp()$address_line3, " ", area_info_rp()$postcode, "<br>",
                                                                   area_info_rp()$telephone, "<br><br>",
                                                                   "Cluster: ", area_info_rp()$cluster,"<br>",
                                                                   "HSCP: ", area_info_rp()$hscp_name, "<br>",
                                                                   "NHS Board: ", area_info_rp()$hb_name, "<br>"
          )}
          else if(input$geographical_area_rp == "Cluster"){paste0("<br><b>", area_info_rp()$cluster,"</b><br>",
                                                                  #"Practices: ", area_info_rp()$practice_code_name, "<br>",
                                                                  "HSCP: ", area_info_rp()$hscp_name, "<br>",
                                                                  "NHS Board: ", area_info_rp()$hb_name, "<br>")}
          else if(input$geographical_area_rp == "HSCP"){paste0("<br><b>", area_info_rp()$hscp_name,"</b><br>",
                                                               "NHS Board: ", area_info_rp()$hb_name, "<br>")}
          else if(input$geographical_area_rp == "Health Board"){paste0("<br><b>", area_info_rp()$hb_name,"</b><br>")}
          else if(input$geographical_area_rp == "Scotland"){paste0("Scotland")}
          ))
})
### Reactive data
area_info_rp <- reactive({
  if(input$geographical_area_rp == "Practice"){
    practice_details <- practice_details %>%
    filter(practice_code_name == input$conditional_filter_1_rp)}
  else if(input$geographical_area_rp == "Cluster"){
    cluster_details <- cluster_details %>%
      select(-c(practice_code, practice_name)) %>%
      unique() %>%
      filter(cluster == input$conditional_filter_1_rp)
      }
  else if(input$geographical_area_rp == "HSCP"){
    hscp_details <- hscp_details %>%
      filter(hscp_name == input$conditional_filter_1_rp)}
  else if(input$geographical_area_rp == "Health Board"){
    hb_details <- hb_details %>%
      filter(hb_name == input$conditional_filter_1_rp)}
})



## Total list size ----

### Render box
output$total_ls_rp <- renderInfoBox({
  infoBox(,
    title= HTML(ifelse(input$geographical_area_rp == "Scotland",
                       paste0("Total list size ", input$geographical_area_rp, "<br>"),
                       paste0("Total list size ", input$conditional_filter_1_rp, "<br>"))),
    HTML(ifelse(total_ls_rp_data()$change >0, 
                paste0(prettyNum(total_ls_rp_data()$list_size, big.mark=","),". That is an increase of ", total_ls_rp_data()$change, 
                       "% since the same quarter the previous year"),
                paste0(prettyNum(total_ls_rp_data()$list_size, big.mark=","),". That is a decrease of ", total_ls_rp_data()$change, 
                       "% since the same quarter the previous year")))
    )
})

### Reactive data
total_ls_rp_data <- reactive({
  if(input$geographical_area_rp == "Scotland"){
    
    ls_change_scotland <- ls_change_scotland %>%
      mutate(change = round(change, 1))
    
  } else if (input$geographical_area_rp == "Health Board") {
    
    ls_change_hb <- ls_change_hb %>%
      filter(hb_name == input$conditional_filter_1_rp) %>%
      mutate(change = round(change, 1))
    
  } else if (input$geographical_area_rp == "HSCP") {
    
    ls_change_hscp <- ls_change_hscp %>%
      filter(hscp_name == input$conditional_filter_1_rp) %>%
      mutate(change = round(change, 1))
    
  } else if (input$geographical_area_rp == "Cluster") {
    
    ls_change_cluster <- ls_change_cluster %>%
      filter(cluster == input$conditional_filter_1_rp) %>%
      mutate(change = round(change, 1))
    
  } else if (input$geographical_area_rp == "Practice") {
    
    ls_change_practice <- ls_change_practice %>%
      filter(practice_code_name == input$conditional_filter_1_rp) %>%
      mutate(change = round(change, 1))
  }
})

## Patient movement ----

### Render box
output$patient_movement <- renderInfoBox({
  infoBox(,
          title= HTML(ifelse(input$geographical_area_rp == "Scotland",
                             paste0("Patient movement since previous quarter ", input$geographical_area_rp, "<br>"),
                             paste0("Patient movement since previous quarter ", input$conditional_filter_1_rp, "<br>"))),
          HTML(paste0("New to patient register: ", patient_movement_data()$patient_count[patient_movement_data()$chi_flag == "New"], "<br>",
                      "New to practice: ", patient_movement_data()$patient_count[patient_movement_data()$chi_flag == "Transferred"], "<br>",
                      "Removed from patient register: ", patient_movement_data()$patient_count[patient_movement_data()$chi_flag == "Removed"]))
  )
})

### Reactive data
patient_movement_data <- reactive({
  if(input$geographical_area_rp == "Scotland"){
    
    scotland_movement <- scotland_movement %>%
      mutate(patient_count = as.character(prettyNum(patient_count, big.mark=",")))
    
  } else if (input$geographical_area_rp == "Health Board") {
    
    hb_movement <- hb_movement %>%
      filter(hb_name == input$conditional_filter_1_rp) %>%
      mutate(patient_count = as.character(prettyNum(patient_count, big.mark=",")))
    
  } else if (input$geographical_area_rp == "HSCP") {
    
    hscp_movement <- hscp_movement %>%
      filter(hscp_name == input$conditional_filter_1_rp) %>%
      mutate(patient_count = as.character(prettyNum(patient_count, big.mark=",")))
    
  } else if (input$geographical_area_rp == "Cluster") {
    
    cluster_movement <- cluster_movement %>%
      filter(cluster == input$conditional_filter_1_rp) %>%
      mutate(patient_count = as.character(prettyNum(patient_count, big.mark=",")))
    
  } else if (input$geographical_area_rp == "Practice") {
    
    practice_movement <- practice_movement %>%
      left_join(select(practice_details, practice_code, practice_code_name)) %>%
      filter(practice_code_name == input$conditional_filter_1_rp) %>%
      mutate(patient_count = as.character(prettyNum(patient_count, big.mark=",")),
             patient_count = ifelse(suppression == 1, "*", patient_count))
  }
})

## Over 65 ----

### Render box
output$over65 <- renderInfoBox({
  infoBox(,
          title= HTML(ifelse(input$geographical_area_rp == "Scotland",
                             paste0("Patients aged 65+ in ", input$geographical_area_rp, "<br>"),
                             paste0("Patients aged 65+ in ", input$conditional_filter_1_rp, "<br>"))),
          HTML(paste0("Number of patients: ", prettyNum(over65_data()$list_size[over65_data()$age_group == "65+"], big.mark=","), "<br>",
                      "Proportion of total population: ", over65_data()$prop65[over65_data()$age_group == "65+"], "%<br>"))
  )
})

### Reactive data
over65_data <- reactive({
  if(input$geographical_area_rp == "Scotland"){
    
    scotland_list_sizes_dd   <- scotland_list_sizes_dd %>%
      filter(sex == "All" & date == max(date)) %>%
      mutate(prop65 = round(sum(.$list_size[.$age_group == "65+"]/
                                     sum(.$list_size)*100),1))
    
  } else if (input$geographical_area_rp == "Health Board") {
    
    hb_list_sizes_dd <- hb_list_sizes_dd %>%
      filter(hb_name == input$conditional_filter_1_rp) %>%
      filter(sex == "All" & date == max(date)) %>%
      mutate(prop65 = round(sum(.$list_size[.$age_group == "65+"]/
                                  sum(.$list_size)*100),1))
    
  } else if (input$geographical_area_rp == "HSCP") {
    
    hscp_list_sizes_dd <- hscp_list_sizes_dd %>%
      filter(hscp_name == input$conditional_filter_1_rp) %>%
      filter(sex == "All" & date == max(date)) %>%
      mutate(prop65 = round(sum(.$list_size[.$age_group == "65+"]/
                                  sum(.$list_size)*100),1))
    
  } else if (input$geographical_area_rp == "Cluster") {
    
    cluster_list_sizes_dd <- cluster_list_sizes_dd %>%
      filter(cluster == input$conditional_filter_1_rp) %>%
      filter(sex == "All" & date == max(date)) %>%
      mutate(prop65 = round(sum(.$list_size[.$age_group == "65+"]/
                                  sum(.$list_size)*100),1))
    
  } else if (input$geographical_area_rp == "Practice") {
    
    practice_list_sizes_dd <- practice_list_sizes_dd %>%
      filter(practice_code_name == input$conditional_filter_1_rp) %>%
      filter(sex == "All" & date == max(date)) %>%
      mutate(prop65 = round(sum(.$list_size[.$age_group == "65+"]/
                                  sum(.$list_size)*100),1))
  }
})

## Care homes ----

### Render box
output$carehome <- renderInfoBox({
  infoBox(title= HTML(ifelse(input$geographical_area_rp == "Scotland",
                             paste0("Patients in care homes in ", input$geographical_area_rp, "<br>"),
                             paste0("Patients in care homes in ", input$conditional_filter_1_rp, "<br>"))),
          HTML(paste0("Number of patients: ", prettyNum(carehome_data()$care_home_residents, big.mark=","), "<br>"))
  )
})

### Reactive data
carehome_data <- reactive({
  if(input$geographical_area_rp == "Scotland"){
    
    ch_trend_scotland  <- ch_trend_scotland %>%
      filter(date == max(date))
    
  } else if (input$geographical_area_rp == "Health Board") {
    
    ch_trend_hb  <- ch_trend_hb %>%
      filter(date == max(date)) %>%
      rename("hb_name" = "area_name") %>%
      filter(hb_name == input$conditional_filter_1_rp)
      
      
  } else if (input$geographical_area_rp == "HSCP") {
    
    ch_trend_hscp  <- ch_trend_hscp %>%
      filter(date == max(date)) %>%
      rename("hscp_name" = "area_name") %>%
      filter(hscp_name == input$conditional_filter_1_rp)
      
    
  } else if (input$geographical_area_rp == "Cluster") {
    
    ch_trend_cluster  <- ch_trend_cluster %>%
      filter(date == max(date))  %>%
      rename("cluster" = "area_name") %>%
      filter(cluster == input$conditional_filter_1_rp)
    
  } else if (input$geographical_area_rp == "Practice") {
    
    ch_trend_practice  <- ch_trend_practice %>%
      filter(date == max(date)) %>%
      rename("practice_code_name" = "area_name") %>%
      filter(practice_code_name == input$conditional_filter_1_rp)
  }
})
# Data Wrangling (Count) ----

list_sizes_rp_count <- reactive({
  if(input$geographical_area_rp == "Scotland"){

scotland_list_sizes_rp <- scotland_list_sizes_rp %>%
  # Dont need "All" category for population pyramid
  filter(sex != "All", age_group != "All") %>% 
  # splitting male and female values
  mutate(`list_size` = ifelse(sex == "Male", yes = `list_size`, no = -`list_size`),
         absval = abs(`list_size`),
         area = "Scotland")
  

} else if (input$geographical_area_rp == "Health Board") {
  
hb_list_sizes_rp <- hb_list_sizes_rp %>%
  # Dont need "All" category for population pyramid
  filter(sex != "All", age_group != "All") %>% 
  filter(hb_name == input$conditional_filter_1_rp) %>% 
  # splitting male and female values
  mutate(`list_size` = ifelse(sex == "Male", yes = `list_size`, no = -`list_size`)) %>% 
  mutate(absval = abs(`list_size`)) %>%
  rename("Health Board Code" = "hb_code",
         "Health Board Name" = "hb_name")

} else if (input$geographical_area_rp == "HSCP") {
  
  hscp_list_sizes_rp <- hscp_list_sizes_rp %>%
    # Dont need "All" category for population pyramid
    filter(sex != "All", age_group != "All") %>% 
    filter(hscp_name == input$conditional_filter_1_rp) %>% 
    # splitting male and female values
    mutate(`list_size` = ifelse(sex == "Male", yes = `list_size`, no = -`list_size`)) %>% 
    mutate(absval = abs(`list_size`))
  
} else if (input$geographical_area_rp == "Cluster") {
  
  cluster_list_sizes_rp <- cluster_list_sizes_rp %>%
    # Dont need "All" category for population pyramid
    filter(sex != "All", age_group != "All") %>% 
    filter(cluster == input$conditional_filter_1_rp) %>% 
    # splitting male and female values
    mutate(`list_size` = ifelse(sex == "Male", yes = `list_size`, no = -`list_size`)) %>% 
    mutate(absval = abs(`list_size`))
  
} else if (input$geographical_area_rp == "Practice") {
  
  practice_list_sizes_rp <- practice_list_sizes_rp %>%
    # Dont need "All" category for population pyramid
    filter(sex != "All", age_group != "All") %>% 
    filter(practice_code_name == input$conditional_filter_1_rp) %>% 
    # splitting male and female values
    mutate(`list_size` = ifelse(sex == "Male", yes = `list_size`, no = -`list_size`)) %>% 
    mutate(absval = abs(`list_size`)) %>%
    select(-practice_code)
}
  })

# Data Wrangling (Rate) ----
# Adding higher level rates based on selected geographical areas

list_sizes_rp_rate <- reactive({
  if(input$geographical_area_rp == "Scotland"){
    
    scotland_list_sizes_rate <- scotland_list_sizes_rate %>%
      # add colour category
      mutate(scotland_colour = as.factor("Scotland"))
    
  } else if (input$geographical_area_rp == "Health Board") {
    
    hb_list_sizes_rate <- hb_list_sizes_rate %>%
      filter(hb_name == input$conditional_filter_1_rp | hb_name == input$conditional_filter_2_rp) %>%
      # add colour category
      mutate(hb_colour = ifelse(hb_name == input$conditional_filter_1_rp, "hb1", "hb2")) %>%
      # replace duplicated rates with na for plot
      group_by(age_group) %>%
      mutate(scotland_rate = ifelse(duplicated(scotland_rate), NA, scotland_rate),
             scotland_colour = as.factor("Scotland")) %>%
      ungroup()
    
  } else if (input$geographical_area_rp == "HSCP") {
    
    hscp_list_sizes_rate <- hscp_list_sizes_rate %>%
      filter(hscp_name == input$conditional_filter_1_rp | hscp_name == input$conditional_filter_2_rp) %>%
      # add colour category
      mutate(hscp_colour = ifelse(hscp_name == input$conditional_filter_1_rp, "hscp1", "hscp2")) %>%
      # replace duplicated rates with na for plot
      group_by(age_group) %>%
      mutate(scotland_rate = ifelse(duplicated(scotland_rate), NA, scotland_rate),
             hb_rate = ifelse(duplicated(hb_rate), NA, hb_rate)) %>%
      ungroup() %>%
      # add colour categories
      mutate(hb_colour = paste0("hb", as.factor(consecutive_id(hb_name))),
             scotland_colour = as.factor("Scotland"))

  } else if (input$geographical_area_rp == "Cluster") {
    
    cluster_list_sizes_rate <- cluster_list_sizes_rate %>%
      filter(cluster == input$conditional_filter_1_rp | cluster == input$conditional_filter_2_rp) %>%
      # add colour category
      mutate(cluster_colour = ifelse(cluster == input$conditional_filter_1_rp, "cluster1", "cluster2")) %>%
      # replace duplicated rates with na for plot
      group_by(age_group) %>%
      mutate(scotland_rate = ifelse(duplicated(scotland_rate), NA, scotland_rate),
             hb_rate = ifelse(duplicated(hb_rate), NA, hb_rate),
             hscp_rate = ifelse(duplicated(hscp_rate), NA, hscp_rate)) %>%
      ungroup() %>%
      # add colour categories
      mutate(hscp_colour = paste0("hscp", as.factor(consecutive_id(hscp_name))),
             hb_colour = paste0("hb", as.factor(consecutive_id(hb_name))),
             scotland_colour = as.factor("Scotland"))
      
  } else if (input$geographical_area_rp == "Practice") {
    
    
    practice_list_sizes_rate <- practice_list_sizes_rate %>%
      filter(practice_code_name == input$conditional_filter_1_rp | practice_code_name == input$conditional_filter_2_rp) %>%
      # add colour category
      mutate(practice_colour = ifelse(practice_code_name == input$conditional_filter_1_rp, "practice1", "practice2")) %>%
      # replace duplicated rates with na for plot
      group_by(age_group) %>%
      mutate(scotland_rate = ifelse(duplicated(scotland_rate), NA, scotland_rate),
             hb_rate = ifelse(duplicated(hb_rate), NA, hb_rate),
             hscp_rate = ifelse(duplicated(hscp_rate), NA, hscp_rate),
             cluster_rate = ifelse(duplicated(cluster_rate), NA, cluster_rate)) %>%
      ungroup() %>%
      # add colour categories
      mutate(cluster_colour = paste0("cluster", as.factor(consecutive_id(cluster))),
             hscp_colour = paste0("hscp", as.factor(consecutive_id(hscp_name))),
             hb_colour = paste0("hb", as.factor(consecutive_id(hb_name))),
             scotland_colour = as.factor("Scotland"))

  }
})

# Plots ------------------------------------------------------------------------
## Population pyramid ----

output$registered_patients_ls <- renderPlotly({
  
  
max_pop <- ceiling((max(abs(list_sizes_rp_count()$list_size))/1000))*1000

tick_vals <- if(any(is.infinite(c(-max_pop,max_pop)))) c(0, 10) else seq(-max_pop, max_pop, length.out = 5)
tick_text <- abs(tick_vals)

# colours for rate bars
rate_colours <- c("Scotland" = "#3F3685", "hb1" = "#9B4393", "hb2" = "#948DA3",
                  "hscp1" = "#0078D4", "hscp2" = "#6B5C85", "cluster1" = "#83BB26", 
                  "cluster2" = "#E1C7DF", "practice1" = "#1E7F84", 
                  "practice2" = "#D26146")

if (input$select_metric_rp == "Count"){

plot <- plot_ly(data = list_sizes_rp_count(), x=~`list_size`, y=~`age_group`, color=~`sex`, text=~absval,
                textposition = 'none', type = "bar", orientation = "h", 
                colors = c("#9B4393", "#3F3685"),
                hovertemplate = paste(" Age: %{y}<br>","Count: %{text:,}")) %>% 
  #Layout
  layout(annotations = list(),
         title = paste0("Age and sex breakdown of registered patients as at ", quarter_name),
         barmode = "overlay",
         yaxis = list(title = list(text = HTML(paste0("Age group")),
                                   standoff = 2L), 
                      rangemode="tozero", fixedrange=TRUE),
         xaxis = list(title = "List size", fixedrange=FALSE, tickangle = 0,
                      tickvals = tick_vals,
                      ticktext = tick_text),
         font = list(family = 'Arial, sans-serif'), # Font
         margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
  config(displaylogo = F)

## Rate bar chart ----

# Rate 
} else if (input$select_metric_rp == "Rate"){
  
  validate(
    need(nrow(list_sizes_rp_rate()) > 0, message = FALSE)
  ) # removes rendering error when selecting from higher to lower level geographies (e.g. HSCP -> HB)
  
  plot <- rp_rate_plot_one(list_sizes_rp_rate())
  
  if(input$geographical_area_rp ==  "Scotland" | "Scotland" %in% input$add_areas) {
    
    plot <- add_trace(p = plot, x=~`age_group`, y=~scotland_rate, color=~scotland_colour,
               textposition = 'none', type = "bar", orientation = "v",
               colors = rate_colours,
               name = ~ "Scotland",
               hovertemplate = paste(" Age: %{x}<br>","Rate: %{y}"))}
  
  # Health Board
  if (input$geographical_area_rp ==  "Health Board"| "Health Board" %in% input$add_areas){
    plot <- add_bars(p = plot, x=~`age_group`, y=~hb_rate, color=~hb_colour,
               textposition = 'none', type = "bar", orientation = "v",
               colors = rate_colours,
               name = ~hb_name,
               hovertemplate = paste(" Age: %{x}<br>","Rate: %{y}"))}
  # HSCP
  if (input$geographical_area_rp ==  "HSCP" | "HSCP" %in% input$add_areas){
    
    plot <- add_bars(p = plot, x=~`age_group`, y=~hscp_rate, color=~hscp_colour,
               textposition = 'none', type = "bar", orientation = "v",
               colors = rate_colours,
               name = ~hscp_name,
               hovertemplate = paste(" Age: %{x}<br>","Rate: %{y}"))}
  
  # Cluster
  if (input$geographical_area_rp ==  "Cluster" | "Cluster" %in% input$add_areas){
    plot <- add_bars(p = plot, x=~`age_group`, y=~cluster_rate, color=~cluster_colour,
               textposition = 'none', type = "bar", orientation = "v",
               colors = rate_colours,
               name = ~cluster,
               hovertemplate = paste(" Age: %{x}<br>","Rate: %{y}"))
    
  }
  # Practice
  if (input$geographical_area_rp ==  "Practice"){
    plot <- add_bars(p = plot, x=~`age_group`, y=~practice_rate, color=~practice_colour,
               textposition = 'none', type = "bar", orientation = "v",
               colors = rate_colours,
               name = ~`name`,
               hovertemplate = paste(" Age: %{x}<br>","Rate: %{y}"))
    
  }
  
  plot
}
})  


# Data download ----
output$qsrp_data <- DT::renderDataTable({
  if (input$select_metric_rp == "Count") {
  DT::datatable(list_sizes_rp_count() %>%
                  select(-c(list_size, Geography)) %>%
                  rename("list_size" = "absval") %>%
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
  } else if (input$select_metric_rp == "Rate") {
    DT::datatable(list_sizes_rp_rate() %>% 
                    select(-c(Geography, name, list_size, contains("colour"))) %>%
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
                    "pageLength" = 10,
                    dom = "tip",
                    responsive = TRUE,
                    autoWidth = TRUE),
                  filter = "top")
  }
  })

output$qsrp_download <- downloadHandler(
  filename = function(){
    # Rate, not Scotland
    if (input$select_metric_rp == "Rate" & input$geographical_area_rp !=  "Scotland") {
      # Write the dataset to the `file` that will be downloaded
      paste0("qs_", input$conditional_filter_1_rp,"_",
             input$conditional_filter_2_rp,
             "_listsize_rate_", quarter, ".xlsx")
      # Rate, Scotland
    } else if ((input$select_metric_rp == "Rate" & input$geographical_area_rp ==  "Scotland")){
      paste0("qs_scotland_listsize_rate_", quarter, ".xlsx")
      # Count, not Scotland
    } else if (input$select_metric_rp == "Count" & input$geographical_area_rp !=  "Scotland"){
      # Write the dataset to the `file` that will be downloaded
      paste0("qs_", input$conditional_filter_1_rp,
             "_listsize_count_", quarter, ".xlsx")
      # Count, Scotland
    } else if (input$select_metric_rp == "Count" & input$geographical_area_rp ==  "Scotland"){
      # Write the dataset to the `file` that will be downloaded
      paste0("qs_scotland_listsize_count_", quarter, ".xlsx")
    }
  },
    content = function(file) {
      if (input$select_metric_rp == "Count") {
      # Write the dataset to the `file` that will be downloaded
        write.xlsx(list_sizes_rp_count(), file)
  } else if (input$select_metric_rp == "Rate"){
      # Write the dataset to the `file` that will be downloaded
    write.xlsx(list_sizes_rp_rate(), file)
    }
  }
)

##This next section of code is used to render the text that will be used in the
#conditional information button pop-ups as well as the plot descriptions.

# Info buttons ----
c_b_1_rp <- reactive({
  ifelse (input$geographical_area_rp == "Scotland",
          'This box can be used to select a specific
          health board, HSCP, cluster, or general
          practice if you select one of these in the
          box above.',
          paste0('This box can be used to select which
                 specific ', input$geographical_area_rp,
                 ' you want to view data for.')
  )})

output$conditional_button_1_rp_text <- renderText(c_b_1_rp())

c_b_2_rp <- reactive({
  ifelse (input$geographical_area_rp == "Scotland",
          'This box can be used to select a second specific
          health board, HSCP, cluster, or general
          practice if you select one of these in the
          geographical area box above, and "rate" in the
          metric box.',
          paste0('This box can be used to select which
                 specific ', input$geographical_area_rp,
                 ' you want to view data for.')
  )})

output$conditional_button_2_rp_text <- renderText(c_b_2_rp())


plot_description_text <- reactive({
  ifelse (input$select_metric_rp == "Count",
          'The plot shows the age-sex profile of registered patients.
          The number of patients is plotted on the x-axis. The
          different age bands are plotted on the y-axis. Male patients are
          plotted to the right, and female patients are plotted to the left.',
          'The plot shows the distribution of patients in the selected geography
          broken down by age group. The individual age bands are plotted along the
          x-axis, while the rate per 100 patients of each age group are plotted on
          the y-axis.'
  )})

output$plot_description_rp_text <- renderText(plot_description_text())
