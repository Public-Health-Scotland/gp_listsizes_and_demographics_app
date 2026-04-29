### MAP  ----
page_3_map <-
tabPanel(
  
  title = "Map",
  value = "map",
  icon = icon_no_warning_fn("globe"),
  # Intro and tab structure----
  h1("Map"), 
  
  div( style = "border-style: solid; 
                       border-color: white; 
                       border-radius:8px; 
                       background-color: white;
                       padding:9.5px;
                       border:1px solid rgba(0,0,0,0.15);",
       HTML("This page shows how patients are distributed across either health boards or HSCPs. 
            It also shows where individual general practices are located in Scotland.")
  ),
  linebreaks(1),
  
  use_cicerone(),
  
#  actionButton("map_guide",
#               "Click here for a guided tour of the page"),
  
  actionButton("map_description",
               label = "Map description",
               icon = icon("chart-line"),
               class = "down"),
  
  bsModal(
    "map_description_b",
    "Map description",
    "map_description",
    map_info_buttons[["Map description"]]
    ),
  
  
  linebreaks(2),
  # Filters ----
  sidebarLayout(
    
    sidebarPanel(
      
      # Set up the main landmark for the page - important for accessibility
      HTML("<main>"),
      ## Geographical area ----
      div(id = "area_type_guide",
          fluidRow(
            column(10,
                   selectizeInput(
                     "area_type_map",
                     HTML("<b>Area Type</b>"),
                     choices = c("Select area",
                                 "Health Board",
                                 "HSCP")
                   ) # end of selectInput
            ), # end of column
            
            column(2,
                   actionButton(
                     "area_type_info_map",
                     label = "",
                     icon = icon("info"),
                     class = "down",
                     style = 'margin-left: -20px;'
                   ), # end of actionButton
                   
                   bsModal(
                     "area_type_info_map_b",
                     "Area type", 
                     "area_type_info_map",
                     map_info_buttons[["Area"]])
            ) # end of column
          ) # end of fluidRow
      ), # end of div
      
      #div(id = "data_guide",
      #    fluidRow(
      #      column(10,
      #             selectizeInput("data",
      #                            HTML("<b>Data</b>"),
      #                            choices = c("Registered Patients",
      #                                        "SIMD",
      #                                        "Urban/Rural")
      #             ), # end of selectizeInput
      #      ), # end of column
      #      
      #      column(2,
      #             actionButton(
      #               "data_info",
      #               label = "",
      #               icon = icon("info"),
      #               class = "down",
      #               style = 'margin-left: -20px;'
      #             ), # end of actionButton
      #             
      #             bsModal(
      #               "data_info_b",
      #               "Data",
      #               "data_info",
      #               data_info_buttons[["Area"]])
      #      ) # end of column
      #    ) # end of fluidRow
      #), # end of div
      ## Age group ----
      div(id = "age_group_guide",
          fluidRow(
            column(10,
                   selectizeInput("age_group_map",
                                  HTML("<b>Age Group</b>"),
                                  choices = c("Select age group", "All",
                                              sort(
                                                unique(
                                                  trends_annual_hb_list_sizes$age_group[trends_annual_hb_list_sizes$age_group != "All"])))
                   ), # end of selectizeInput
            ), # end of column
            
            column(2,
                   actionButton(
                     "age_group_info_map",
                     label = "",
                     icon = icon("info"),
                     class = "down",
                     style = 'margin-left: -20px;'
                   ), # end of actionButton
                   
                   bsModal(
                     "age_info_map_b",
                     "Age group",
                     "age_group_info_map",
                     map_info_buttons[["Age"]])
            ) # end of column
          ) # end of fluidRow
      ), # end of div
      
      linebreaks(1), 
      

    ), # end of sidebarPanel
    # Map ----
    mainPanel(withSpinner(
                leafletOutput(outputId = "mapfunction", height = 700),
                hide.ui = F)
              ), # end of mainPanel
    
  ), # sidebarLayout
  
  linebreaks(2),
  
  # html file containing landing page links 
  htmlTemplate("www/bottom_links.html")
  
)  # end of tabpanel

