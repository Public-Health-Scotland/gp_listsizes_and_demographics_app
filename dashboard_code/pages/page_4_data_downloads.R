#### Page 4 ##### 
#### Data Downloads #####################

page_4_data_downloads <-  tabPanel(
  shinyjs::useShinyjs(),
  value = "datadownload",
  
  title = "Data Downloads",
  # Look at https://fontawesome.com/search?m=free for icons
  icon = icon_no_warning_fn("database"),
  # Intro and tab structure----
  h1("Data Downloads"),

  div( style = "border-style: solid; 
                       border-color: white; 
                       border-radius:8px; 
                       background-color: white;
                       padding:9.5px;
                       border:1px solid rgba(0,0,0,0.15);",
    HTML(paste0(p("On this page, you can download data in a format that may not have been available elsewhere in the dashboard."), 
    p("Data will show in the form of a table below."), 
    p("Please wait for one download to complete before initiating
       another download.")
    )
    )
    ), 
    
    linebreaks(2),
    # Filters ----
    sidebarLayout(
      
      sidebarPanel(
        
        # Set up the main landmark for the page - important for accessibility
        HTML("<main>"),
        ## Data type ----
        div(id = "data_guide",
            fluidRow(
              column(10,
                     selectizeInput("data_type_dd",
                                    HTML("<b>Data</b>"),
                                    choices = c("List Size by Age/Sex",
                                                "List Size by SIMD",
                                                "List Size by Urban/Rural Classification",
                                                "Number of Practices",
                                                "Care Home")
                     ), # end of selectizeInput
              ), # end of column
              
              column(2,
                     actionButton(
                       "data_type_info",
                       label = "",
                       icon = icon("info"),
                       class = "down",
                       style = 'margin-left: -20px;'
                     ), # end of actionButton
                     
                     bsModal(
                       "data_info_b",
                       "Data",
                       "data_type_info",
                       download_info_buttons[["Data type"]])
              ) # end of column
            ) # end of fluidRow
        ), # end of div
        
        ## Time period ----
        div(id = "time_period_dd_guide",
            fluidRow(
              
              column(10,
                     uiOutput("time_period_dd")
              ), # end of column
              column(2,
                     actionButton(
                       "time_period_info_dd",
                       label = "",
                       icon = icon("info"),
                       class = "down",
                       style = 'margin-left: -20px;'
                     ),
                     
                     bsModal(
                       "time_period_info_dd_b",
                       "Time period", 
                       "time_period_info_dd",
                       download_info_buttons[["Time"]])
              ) # end of column
            ) # end of fluidRow
        ), # end of div
        
        ## Geographical area ----
        div(id = "area_type_guide",
            fluidRow(
              column(10,
                     selectizeInput("area_type_dd",
                                    HTML("<b>Area Type</b>"),
                                    choices = c("Scotland",
                                                "Health Board",
                                                "HSCP",
                                                "Cluster",
                                                "Practice")
                     ), # end of selectizeInput
              ), # end of column
              
              column(2,
                     actionButton(
                       "area_type_info_dd",
                       label = "",
                       icon = icon("info"),
                       class = "down",
                       style = 'margin-left: -20px;'
                     ), # end of actionButton
                     
                     bsModal(
                       "area_type_info__dd_b",
                       "Area type",
                       "area_type_info_dd",
                       download_info_buttons[["Area"]])
              ) # end of column
            ) # end of fluidRow
        ), # end of div
        
        ## Area 1 ----
        div(id = "conditional_filter_1_dd_guide",
            fluidRow(
              
              column(10,
                     uiOutput("conditional_filter_1_dd")
              ), # end of column
              column(2,
                     actionButton(
                       "area_1_info_dd",
                       label = "",
                       icon = icon("info"),
                       class = "down",
                       style = "margin-left: -20px;"),
                     
                     
                     bsModal(
                       "area_1_info_dd_b",
                       "Area 1",
                       "area_1_info_dd",
                       textOutput("conditional_button_1_dd_text"))
              ) # end of column
            ) # end of fluidRow
        ), # end of div
        
        linebreaks(1), 
        

      ), # end of sidebarPanel
      
      mainPanel(
        
        div( style = "border-style: solid; 
                            border-color: gray; 
                            border-radius:8px; 
                            padding:9.5px;
                            border:1px solid rgba(0,0,0,0.15);",
             
             # Data table ----
             fluidRow(
               column(11, 
                      div(id = "data_plot",
                          
                          div( style = "position:relative",
                               
                               uiOutput("data_plot_header"),
                               dataTableOutput("dd_table"), style = "overflow-x: scroll; overflow-y: scroll;",
                               
                               linebreaks(1), 
                               ## Data download ----
                               div(id ="dd_table_download",
                                   fluidRow(
                                     column(3,
                                            downloadButton(
                                              "dd_download", 
                                              "Download data")
                                     ) # end of column
                                   ), # end of fluidRow
                               ) # end of div
                          ) # end of div
                      ) # end of div
               ) # end of column
             ) # end of fluidRow 
        ), # end of div
        

        
      ), # end of mainPanel
      
    ), # sidebarLayout
    
    linebreaks(2),
    
    # html file containing landing page links 
    htmlTemplate("www/bottom_links.html")
    
    )  # end of tabpanel

    
    