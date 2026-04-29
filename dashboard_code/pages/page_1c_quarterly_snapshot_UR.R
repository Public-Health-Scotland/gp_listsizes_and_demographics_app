####################### Page 1c  #######################
########## QUARTERLY SNAPSHOT URBAN RURAL   ############

tabPanel(
  
  title = "Urban/Rural",
  
  value = "intro",
  # Intro and tab structure ----
  fluidRow(
  column(11, 
  
    h1(paste0("Urban/Rural as at ", quarter_name)),
    
    div( style = "border-style: solid; 
                       border-color: white; 
                       border-radius:8px; 
                       background-color: white;
                       padding:9.5px;
                       border:1px solid rgba(0,0,0,0.15);",
         HTML(paste0("This page shows the number of registered patients at GP practices, broken down by
                     the patient’s 2020 Scottish Government Urban Rural Classification. Values of 1 represent
                     patients living in the largest urban areas, while values of 8 represent patients living
                     in the most remote rural areas.<br>
                     Data Source: Community Health Index (CHI) database; Scottish Postcode Directory")
         )
      ),
      linebreaks(1),
      
    # add the below for the guide button placement
    use_cicerone(),
    
#    actionButton(
#      "qsur_guide", 
#      "Click here for a guided tour of the page"),
    
    actionButton(
      "qsur_plot_description",
      label = "Plot description",
      icon = icon("chart-line"),
      class = "down"),
  
    bsModal(
      "qsur_plot_description_b",
      "Quarterly Snapshot Urban/Rural",
      "qsur_plot_description",
      qs_info_buttons[["Plot description_ur"]]
      )
  ),
  ),

  linebreaks(1),

   # Filters ----
   sidebarLayout(
     sidebarPanel( width = 3,

       # Set up the main landmark for the page
       # Important for accessibility
       HTML("<main>"),
       
       ## Data type ----
       div(id = "metric_guide", 
           
           fluidRow(
             
             column(10,
                    selectizeInput(
                      "select_metric_ur",
                      HTML("<b>Metric</b>"),
                      choices = c("Count",
                                  "Proportion")
                    ), # end of selectizeInput
             ), # end of column
             column(2,
                    actionButton(
                      "metric_info_ur",
                      label = "",
                      icon = icon("info"),
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    bsModal(
                      "metric_info_ur_b",
                      "Metric",
                      "metric_info_ur",
                      qs_info_buttons[["Count or proportion"]])
             ) # end of column
           ) # end of fluidRow
       ), # end of div
       
       ## Geographical area ----
       # div id is necessary for cicerone guide 
       div(id = "geographical_area_guide", 
           
           fluidRow(
             column(10,
                    selectizeInput(
                      "geographical_area_ur",
                      HTML("<b>Geographical Area</b>"),
                      choices =  c("Scotland",
                                   "Health Board",
                                   "HSCP",
                                   "Cluster",
                                   "Practice")),
             ), # end of column
             column(2,
                    
                    actionButton(
                      "geographical_area_info_ur",
                      label = "",
                      icon = icon("info"), 
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    bsModal(
                      "geographical_area_info_ur_b",
                      "Geographical area",
                      "geographical_area_info_ur",
                      qs_info_buttons[["Area"]])
             ) # end of column
           ) # end of fluidRow 
       ), # end of div
       
       ## Area 1 ----
       div(id = "conditional_filter_1_ur_guide", 
           
           fluidRow(
             
             column(10,
                    uiOutput("conditional_filter_1_ur")
             ), # end of column
             column(2,
                    actionButton(
                      "area_1_info_qs_ur",
                      label = "",
                      icon = icon("info"),
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    bsModal(
                      "Area_1_info_ur_b",
                      "Area 1",
                      "area_1_info_qs_ur",
                      textOutput("conditional_button_1_ur_text"))
             ) # end of column
           ) # end of fluidRow
       ), # end of div
       
       ## Area 2 ----
       div(id = "conditional_filter_2_ur_guide", 
           
           fluidRow(
             
             column(10,
                    uiOutput("conditional_filter_2_ur")
             ), # end of column
             column(2,
                    actionButton(
                      "area_2_info_qs_ur",
                      label = "",
                      icon = icon("info"),
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    
                    bsModal(
                      "Area_2_info_ur_b",
                      "Area 2",
                      "area_2_info_qs_ur",
                      textOutput("conditional_button_2_ur_text"))
             ) # end of column
           ) # end of fluidRow
       ), # end of div
       
       linebreaks(1),
       # Info boxes ----
       ## Area info ----
     fluidRow(
       column(12,
              infoBoxOutput(width = 12, 'info_area_ur')
       )
     )
      
       
       ),# end of side bar panel
     
       # Right hand column
       mainPanel(
         #fluidRow(
         #  infoBox("Total List Size", div("Data here"), width = 3),
         #  infoBox("% change from same time last year", div("Data here"), width = 3),
         #  infoBox("% over 65", div("Data here"), width = 3),
         #  infoBox("Deep end practice?", div("Data here"), width = 3)
         #),
         #
         #linebreaks(1),

         div(style = "border-style: solid;
                      border-color: gray;
                      border-radius:8px;
                      padding:9.5px;
                      border:1px solid rgba(0,0,0,0.15);",
             # Plot ----
             
              fluidRow(
                column(11,
                       div(id ="qsur_plot_guide",
                           div(
                             style = "position:relative",

                             uiOutput("qsur_plot_header"),
                             uiOutput("qsur_selected_plot"),

                             tags$head(
                               tags$style("#qsur_selected_plot{
                                          color: grey;
                                          font-size: 12px;
                                          font-style: italic;
                                          padding-left: 15px;}")
                             ), # end of tags
                             withSpinner(plotlyOutput("ur_plot")),
                             ) # end of div
                           ) # end of div
                       )
                )
             ),
         
         linebreaks(1),
         
         div(style = "border-style: solid; 
          border-color: gray; 
          border-radius:8px; 
          padding:9.5px;
          border:1px solid rgba(0,0,0,0.15);",
             # Data table ----
             
             fluidRow(
               column(11,
                      uiOutput("qsur_table_header"),
               ) # end of column
               
             ), # end of fluidRow 
             
             fluidRow( 
               column(11,
                      uiOutput("qsur_selected_table"), 
                      tags$head(
                        tags$style("#qsur_selected_table{color: grey;
                                    font-size: 12px;
                                    font-style: italic;
                                    padding-left: 15px;}"
                        )
                      ), # end of tags
                      dataTableOutput("qsur_data"), style = "overflow-x: scroll; overflow-y: scroll;",
               ) # end of column
             ), # end of fluidRow
             
             linebreaks(1),
             ## Data download ----
             
             div(id ="qsur_download_guide",
                 fluidRow(
                   column(3,
                          downloadButton("qsur_download",
                                         "Download data")
                   ) # end of column
                 ), # end of fluidRow
                 
             ) 
         ) # end of div
         
       ) # end of div
   ), # end of mainPanel
  linebreaks(2)
  
) # end of tabPanel
#}) # renderUI


