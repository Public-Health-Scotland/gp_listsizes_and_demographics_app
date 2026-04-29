####################### Page 2a  #######################
############## TRENDS REGISTERED PATIENTS ##################.

#page_2a_trends_registered_patients <- tabsetPanel(
  
  tabPanel(title = "Registered Patients", 
           
           value = "intro",
           
           # Intro and tab structure----
           h1("Registered Patients"),
           
           div( style = "border-style: solid; 
                       border-color: white; 
                       border-radius:8px; 
                       background-color: white;
                       padding:9.5px;
                       border:1px solid rgba(0,0,0,0.15);",
                HTML("This page shows the number of registered patients at GP practices, 
                     and how this has changed over time. You can choose to view this trend for 
                     all patients, or for specific age groups and either male or female patients.<br>
                     Data Source: Community Health Index (CHI) database")
           ),
           linebreaks(1),
           
           use_cicerone(),
           
#           actionButton(
#             "trendsrp_guide",
#             "Click here for a guided tour of the page"),
           
           actionButton(
             "trendsrp_plot_description",
             label = "Plot description",
             icon = icon("chart-line"),
             class = "down"),
           
           bsModal(
             "trendsrp_plot_description_b",
             "Trends Registered Patients",
             "trendsrp_plot_description",
             trends_info_buttons[["Plot description_trend_rp"]]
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
                            "time_period_trend_rp",
                            HTML("<b>Time period</b>"),
                            choices = c("Annual",
                                        "Quarterly")
                            ) # end of selectInput
                          ), # end of column
                  
                   column(2,
                      actionButton(
                        "time_period_info",
                        label = "",
                        icon = icon("info"),
                        class = "down",
                        style = 'margin-left: -20px;'
                        ), # end of actionButton
             
                      bsModal(
                        "time_period_info_b",
                        "Time period", 
                        "time_period_info",
                        trends_info_buttons[["Time"]])
                      ) # end of column
                   ) # end of fluidRow
                   ), # end of div
               ## Geographical area ----
               div(id = "area_type_guide",
                   fluidRow(
                     column(10,
                            selectizeInput("area_type_trend_rp",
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
                            "area_type_info",
                            label = "",
                            icon = icon("info"),
                            class = "down",
                            style = 'margin-left: -20px;'
                            ), # end of actionButton
                          
                          bsModal(
                            "area_type_info_b",
                            "Area type",
                            "area_type_info",
                            trends_info_buttons[["Area"]])
                          ) # end of column
                   ) # end of fluidRow
                   ), # end of div
               ## Area 1 ----
               div(id = "conditional_filter_1_trends_rp_guide",
                   fluidRow(
                     
                     column(10,
                            uiOutput("conditional_filter_1_trends_rp")
                     ), # end of column
                     column(2,
                            actionButton(
                              "area_1_info_trend_rp",
                              label = "",
                              icon = icon("info"),
                              class = "down",
                              style = "margin-left: -20px;"),
                            
                            
                            bsModal(
                              "area_1_info_trend_rp_b",
                              "Area 1",
                              "area_1_info_trend_rp",
                              textOutput("conditional_button_1_trend_rp_text"))
                     ) # end of column
                   ) # end of fluidRow
               ), # end of div
               ## Area 2 ----
               div(id = "conditional_filter_2_trends_rp_guide",
                   fluidRow(
                     
                     column(10,
                            uiOutput("conditional_filter_2_trends_rp")
                     ), # end of column
                     column(2,
                            actionButton(
                              "area_2_info_trend_rp",
                              label = "",
                              icon = icon("info"),
                              class = "down",
                              style = "margin-left: -20px;"),
                            
                            
                            bsModal(
                              "area_2_info_trend_rp_b",
                              "Area 2",
                              "area_2_info_trend_rp",
                              textOutput("conditional_button_2_trend_rp_text"))
                              
                     ) # end of column
                   ) # end of fluidRow
               ), # end of div
               ## Age group ----
               div(id = "age_group_guide",
                   fluidRow(
                     column(10,
                            uiOutput("age_group_trends_rp"),
                     ), # end of column
                     column(2,
                            actionButton(
                              "age_group_info_trend",
                              label = "",
                              icon = icon("info"),
                              class = "down",
                              style = 'margin-left: -20px;'
                            ), # end of actionButton
                            
                            #uiOutput("age_group_trends_rp_info_button"),
                            
                            bsModal(
                              "age_group_info_trend_b",
                              "Age group",
                              "age_group_info_trend",
                              trends_info_buttons[["Age"]])
                     ) # end of column
                   ) # end of fluidRow
               ), # end of div  
              ## Sex ----
               div(id = "sex_guide",
                   fluidRow(
                     column(10,
                            uiOutput("sex_trends_rp"),
                     ), # end of column
                     column(2,
                            actionButton(
                              "sex_info",
                              label = "",
                              icon = icon("info"),
                              class = "down",
                              style = "margin-left: -20px;"
                            ),
                     
                      
                            #      uiOutput("sex_trends_rp_info_button"),
                            
                            bsModal(
                              "sex_info_b",
                              "Sex",
                              "sex_info",
                              trends_info_buttons[["Sex"]])
                     ) # end of column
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
                     div(id = "trendsrp_plot_guide",
                         
                         div(style = "position:relative",
                         uiOutput("trendsrp_plot_header"),
                         uiOutput("trendsrp_selected_plot"),
                         
                         tags$head(
                           tags$style("#reminder_trendsrp_selected_plot{
                                          color: grey;
                                          font-size: 12px;
                                          font-style: italic;
                                          padding-left: 15px;}")
                         ), # end of tags
                         
                         withSpinner(plotlyOutput("trendsrp_plot")),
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
                       uiOutput("trendsrp_table_header"), 
                       uiOutput("trendsrp_selected_table"), 
                       
                       tags$head(
                         tags$style("#trendsrp_selected_table{
                                    color: grey;
                                    font-size: 12px;
                                    font-style: italic;
                                    padding-left: 15px;}")
                       ), # end of tags
                )
                
                # data download
              ),
            dataTableOutput("trends_rp_table"), style = "overflow-x: scroll; overflow-y: scroll;",
            
            linebreaks(1), 
            ## Data download ----
              div(id ="trendsrp_table_download",
                  fluidRow(
                  column(3,
                         downloadButton(
                           "trendsrp_download", 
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
  

  #) # end of tabsetPanel

