####################### Page 2c  #######################
############## TRENDS AGE SEX #############

#page_2c_trends_change_age_sex <- 
  tabPanel(
  
  title = "Change in Age/Sex",
  
  value = "intro",
  # Intro and tab structure----
  h1("Change in Age/Sex"),
  
  div( style = "border-style: solid; 
                       border-color: white; 
                       border-radius:8px; 
                       background-color: white;
                       padding:9.5px;
                       border:1px solid rgba(0,0,0,0.15);",
       HTML("This page shows how the age-sex profile of registered patients in GP practices has changed over time.<br>
            Data Source: Community Health Index (CHI) database")
  ),
  linebreaks(1),
  
  # add the below for the guide button placement
  use_cicerone(),
#  actionButton(
#    "trends_change_age_sex_guide",
#    "Click here for a guided tour of the page"),
  
  actionButton(
    "trends_change_age_sex_plot_description",
    label = "Plot description",
    icon = icon("chart-line"),
    class = "down"),
  
  bsModal(
    "trends_change_age_sex_plot_description_b",
    "Trends Change Age Sex",
    "trends_change_age_sex_plot_description",
    trends_info_buttons[["Plot description_trend_as"]]
             ),
  
  linebreaks(2),
  # Filters ----
  sidebarLayout(
    
    sidebarPanel(
      
      # Set up the main landmark for the page - important for accessibility
      HTML("<main>"),
      
      ## Time period ----
      div(id = "time_period_guide",
          fluidRow(
            column(10,
                   selectizeInput(
                     "time_period_trend_age_sex",
                     HTML("<b>Time period</b>"),
                     choices = c("Annual",
                                 "Quarterly")
                   ) # end of selectInput
            ), # end of column
            
            column(2,
                   actionButton(
                     "time_period_info_as",
                     label = "",
                     icon = icon("info"),
                     class = "down",
                     style = 'margin-left: -20px;'
                   ), # end of actionButton
                   
                   bsModal(
                     "time_period_info_as_b",
                     "Time period", 
                     "time_period_info_as",
                     trends_info_buttons[["Time"]])
            ) # end of column
          ) # end of fluidRow
      ), # end of div
      ## Geographical area ----
      div(id = "area_type_guide",
          fluidRow(
            column(10,
                   selectizeInput("area_type_trend_age_sex",
                                  HTML("<b>Area Types</b>"),
                                  choices = c("Scotland",
                                              "Health Board",
                                              "HSCP",
                                              "Cluster",
                                              "Practice")
                   ), # end of selectizeInput
            ), # end of column
            
            column(2,
                   actionButton(
                     "area_type_info_as",
                     label = "",
                     icon = icon("info"),
                     class = "down",
                     style = 'margin-left: -20px;'
                   ), # end of actionButton
                   
                   bsModal(
                     "area_type_info_as_b",
                     "Area type",
                     "area_type_info_as",
                     trends_info_buttons[["Area"]])
            ) # end of column
          ) # end of fluidRow
      ), # end of div
      ## Area 1 ----
      div(id = "conditional_filter_1_trends_age_sex_guide",
          fluidRow(
            
            column(10,
                   uiOutput("conditional_filter_1_trends_age_sex")
            ), # end of column
            column(2,
                   actionButton(
                     "area_1_info_as",
                     label = "",
                     icon = icon("info"),
                     class = "down",
                     style = "margin-left: -20px;"),
                   
                   bsModal(
                     "area_1_info_as_b",
                     "Area 1",
                     "area_1_info_as",
                     textOutput("conditional_button_1_as_text"))            ) # end of column
          ) # end of fluidRow
      ), # end of div
      
      linebreaks(1), 
      
    ), # end of sidebarPanel
    
    mainPanel(
      
      div(
        style = "border-style: solid;
                      border-color: gray;
                      border-radius:8px;
                      padding:9.5px;
                      border:1px solid rgba(0,0,0,0.15);",
        # Plot ----
        fluidRow(
          column(12, 
                 div(id = "trends_age_sex_plot_guide",
                     
                     div(style = "position:relative",
                         uiOutput("trends_age_sex_plot_header"),
                         uiOutput("trends_age_sex_selected_plot"),
                         
                         tags$head(
                           tags$style("#reminder_trends_age_sex_selected_plot{
                                          color: grey;
                                          font-size: 12px;
                                          font-style: italic;
                                          padding-left: 15px;}")
                         ), # end of tags
                         
                         withSpinner(plotlyOutput("trends_age_sex_plot")),
                     ) # end of div
                 ) # end of div
          ) # end of column
        ) # end of fluidRow 
      ), # end of div
      
      
      linebreaks(1),
      
      div(style = "border-style: solid; 
                         border-color: gray; 
                         border-radius:8px; 
                         padding:9.5px;
                         border:1px solid rgba(0,0,0,0.15);",
          
          # Data table ----
          fluidRow(
            column(12,
                   uiOutput("trends_change_age_sex_table_header"), 
                   uiOutput("trends_change_age_sex_selected_table"), 
                   
                   tags$head(
                     tags$style("#trends_change_age_sex_selected_table{
                                    color: grey;
                                    font-size: 12px;
                                    font-style: italic;
                                    padding-left: 15px;}")
                   ), # end of tags
            )
            
            # data download
           
          ),
           dataTableOutput("trends_change_age_sex_table"), style = "overflow-x: scroll; overflow-y: scroll;",

           linebreaks(1), 
           
           div(id ="trends_change_age_sex_table_download",
               ## Data download ----
               fluidRow(
                 column(3,
                        downloadButton(
                          "trends_change_age_sex_download", 
                          "Download data")
                 ) # end of column
               ), # end of fluidRow
           ) # end of div
      ) # end of div
    ), # end of mainPanel
    
  ), # sidebarLayout
  
  linebreaks(2),
  
  # html file containing landing page links 
  htmlTemplate("www/bottom_links.html")
  
  )  # end of tabpanel

