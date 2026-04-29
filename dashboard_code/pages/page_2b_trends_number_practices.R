####################### Page 2b  #######################
############## TRENDS NUMBER OF PRACTICES ##################.

#page_2b_trends_number_practices <- tabsetPanel(
  
  tabPanel(title = "Number of GP Practices",
           
           value = "intro",
           # Intro and tab structure----
           h1("Number of GP Practices"),
           
           div( style = "border-style: solid; 
                       border-color: white; 
                       border-radius:8px; 
                       background-color: white;
                       padding:9.5px;
                       border:1px solid rgba(0,0,0,0.15);",
                HTML("This page shows the number of open GP practices, and how this has changed over time with a breakdown by practice type. The three practice types are: <br>
                GMS: GP-run with a General Medical Services (GMS) negotiated contract. <br>
                17C: GP-run with a locally negotiated agreement between the NHS Board and the GP practice. <br>  
                2C: NHS Board-run, with all GPs and practice staff being salaried to the local NHS Board.<br>
                Data Source: National Primary Care Clinicians Database (NPCCD)")
           ),
           linebreaks(1),
           
           use_cicerone(),
#           actionButton(
#             "trends_practice_no_guide",
#             "Click here for a guided tour of the page"),
           
           actionButton(
             "trends_practice_no_plot_description",
             label = "Plot description",
             icon = icon("chart-line"),
             class = "down"),
           
           bsModal(
             "trends_practice_no_plot_description_b",
             "Trends Number of Practices",
             "trends_practice_no_plot_description",
             trends_info_buttons[["Plot description_trend_np"]]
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
                            selectizeInput("area_type_trend_practice_no",
                                           HTML("<b>Area Types</b>"),
                                           choices = c("Scotland",
                                                       "Health Board",
                                                       "HSCP")
                            ), # end of selectizeInput
                     ), # end of column
                     
                     column(2,
                            actionButton(
                              "area_type_info_trend_prac",
                              label = "",
                              icon = icon("info"),
                              class = "down",
                              style = 'margin-left: -20px;'
                            ), # end of actionButton
                            
                            bsModal(
                              "area_type_info_trend_prac_b",
                              "Area type",
                              "area_type_info_trend_prac",
                              trends_info_buttons[["Area"]])
                     ) # end of column
                   ) # end of fluidRow
               ), # end of div
               ## Area 1 ----
               div(id = "conditional_filter_1_trends_practice_no_guide",
                   fluidRow(
                     
                     column(10,
                            uiOutput("conditional_filter_1_trends_practice_no")
                     ), # end of column
                     column(2,
                            actionButton(
                              "area_type_info_trends_practice_no",
                              label = "",
                              icon = icon("info"),
                              class = "down",
                              style = 'margin-left: -20px;'
                            ),
                            #uiOutput("conditional_button_1_trends_practice_no"),
                            
                            bsModal(
                              "area_1_info_trends_practice_no_b",
                              "Area 1",
                              "area_type_info_trends_practice_no",
                              textOutput("conditional_button_1_trends_practice_no"))
                                                   ) # end of column
                   ) # end of fluidRow
               ), # end of div
               
              # div(id = "conditional_filter_2_trends_practice_no_guide",
              #     fluidRow(
              #       
              #       column(10,
              #              uiOutput("conditional_filter_2_trends_practice_no")
              #       ), # end of column
              #       column(2,
              #              uiOutput("conditional_button_2_trends_practice_no"),
              #              
              #              bsModal(
              #                "area_2_info_b",
              #                "Area 2",
              #                "area_2_info",
              #                trends_info_buttons[["Area 2"]])
              #       ) # end of column
              #     ) # end of fluidRow
              # ), # end of div
               
               
               linebreaks(1), 
               

             ), # end of sidebarPanel
             # Plot ----
             mainPanel(
               
               div(
                 style = "border-style: solid;
                      border-color: gray;
                      border-radius:8px;
                      padding:9.5px;
                      border:1px solid rgba(0,0,0,0.15);",
                 fluidRow(
                   column(12, 
                          div(id = "trends_practice_no_plot_guide",
                              
                              div(style = "position:relative",
                                  uiOutput("trends_practice_no_plot_header"),
                                  uiOutput("trendsrp_practice_no_selected_plot"),
                                  
                                  tags$head(
                                    tags$style("#reminder_trends_practice_no_selected_plot{
                                          color: grey;
                                          font-size: 12px;
                                          font-style: italic;
                                          padding-left: 15px;}")
                                  ), # end of tags
                                  
                                  withSpinner(plotlyOutput("trends_practice_no_plot")),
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
                            uiOutput("trends_practice_no_table_header"), 
                            uiOutput("trends_practice_no_selected_table"), 
                            
                            tags$head(
                              tags$style("#trends_practice_no_selected_table{
                                    color: grey;
                                    font-size: 12px;
                                    font-style: italic;
                                    padding-left: 15px;}")
                            ), # end of tags
                     )
                     
                     # data download
                   ),
                   dataTableOutput("trends_practice_no_table"), style = "overflow-x: scroll; overflow-y: scroll;",
                   
                   linebreaks(1), 
                   ## Data download ----
                   div(id ="trends_practice_no_table_download",
                       fluidRow(
                         column(3,
                                downloadButton(
                                  "trends_practice_no_download", 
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
