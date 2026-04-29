####################### Page 1b  #######################
############## QUARTERLY SNAPSHOT SIMD  #############

tabPanel(

   title = "SIMD",
    
   value = "intro",
   # Intro and tab structure ----
   fluidRow(
     
     column(11,
                           
       h1(paste0("SIMD as at ", quarter_name)),
       
       div( style = "border-style: solid; 
                       border-color: white; 
                       border-radius:8px; 
                       background-color: white;
                       padding:9.5px;
                       border:1px solid rgba(0,0,0,0.15);",
            HTML(paste0("This page shows the number of registered patients at GP practices, broken down by 
                        Scottish Index of Multiple Deprivation (SIMD) decile. Values of 1 represent patients living in 
                        the 10% most deprived areas, while values of 10 represent patients living in the 10% least 
                        deprived areas.<br>
                        Data Source: Community Health Index (CHI) database; Scottish Postcode Directory")
            )
       ),
       linebreaks(1),
       
       # add the below for the guide button placement
       use_cicerone(),
#       actionButton(
#         "qssimd_guide", 
#         "Click here for a guided tour of the page"),
       
       actionButton(
         "qssimd_plot_description",
         label = "Plot description",
         icon = icon("chart-line"),
         class = "down"),
       
       bsModal(
         "qssimd_plot_description_b",
         "Quarterly Snapshot SIMD",
         "qssimd_plot_description",
         qs_info_buttons[["Plot description_simd"]]
         )
     )
   ),
   
   linebreaks(1),
   
   # Filters ----
   sidebarLayout( 
     sidebarPanel( width = 3,
       
       # Set up the main landmark for the page - important for accessibility
       HTML("<main>"),
       
       ## Data type ----
       # Select metric
       div(id = "metric_guide", 
           
           fluidRow(
             
             column(10,
                    selectizeInput(
                      "select_metric_simd",
                      HTML("<b>Metric</b>"),
                      choices = c("Count",
                                  "Proportion")
                    ), # end of selectizeInput
             ), # end of column
             column(2,
                    actionButton(
                      "metric_info_simd",
                      label = "",
                      icon = icon("info"),
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    bsModal(
                      "metric_info__simd_b",
                      "Metric",
                      "metric_info_simd",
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
                      "geographical_area_simd",
                      HTML("<b>Geographical Area</b>"),
                      choices =  c("Scotland",
                                   "Health Board",
                                   "HSCP",
                                   "Cluster",
                                   "Practice")),
             ), # end of column
             column(2,
                    
                    actionButton(
                      "geographical_area_info_simd",
                      label = "",
                      icon = icon("info"), 
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    bsModal(
                      "geographical_area_info_simd_b",
                      "Geographical area",
                      "geographical_area_info_simd",
                      qs_info_buttons[["Area"]])
             ) # end of column
           ) # end of fluidRow 
       ), # end of div
       
       ## Area 1 ----
       div(id = "conditional_filter_1_simd_guide", 
           
           fluidRow(
             
             column(10,
                    uiOutput("conditional_filter_1_simd")
             ), # end of column
             column(2,
                    actionButton(
                      "area_1_info_qs_simd",
                      label = "",
                      icon = icon("info"),
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    
                    bsModal(
                      "Area_1_info_simd_b",
                      "Area 1",
                      "area_1_info_qs_simd",
                      textOutput("conditional_button_1_simd_text"))
             ) # end of column
           ) # end of fluidRow
       ), # end of div
       
       ## Area 2 ----
       div(id = "conditional_filter_2_simd_guide", 
           
           fluidRow(
             
             column(10,
                    uiOutput("conditional_filter_2_simd")
             ), # end of column
             column(2,
                    actionButton(
                      "area_2_info_qs_simd",
                      label = "",
                      icon = icon("info"),
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    bsModal(
                      "Area_2_info_simd_b",
                      "Area 2",
                      "area_2_info_qs_simd",
                      textOutput("conditional_button_2_simd_text"))
             ) # end of column
           ) # end of fluidRow
       ), # end of div

             linebreaks(1),
             
       #Info boxes ----
       ## Area info ----
       fluidRow(
         column(12,
                infoBoxOutput(width = 12, 'info_area_simd')
         )
       )
       ), # end of side bar panel

       # Right hand column
     ## Value boxes ----
     
       mainPanel(
         fluidRow(
           infoBoxOutput('simd_top15', width = 6),
           class = 'data_boxes_simd'),
         
         linebreaks(1),
         
         div( style = "border-style: solid; 
                       border-color: gray; 
                       border-radius:8px; 
                       padding:9.5px;
                       border:1px solid rgba(0,0,0,0.15);",
              # Plot ----

              fluidRow(
                column(11,
                       
                       div(id = "qssimd_plot",
                           div(
                             style = "position:relative",

                             uiOutput("qssimd_plot_header"),

                             uiOutput("qssimd_selected_plot"),
                             
                             tags$head(
                               tags$style("#qssimd_selected_plot{
                                          color: grey;
                                          font-size: 12px;
                                          font-style: italic;
                                          padding-left: 15px;}")
                               ), # end of tags
                             withSpinner(plotlyOutput("simd_plot")),
                           )
                       )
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
                column(11,
                       uiOutput("qssimd_table_header"),
                ) # end of column
                
              ), # end of fluidRow 
              
              fluidRow( 
                column(11,
                       uiOutput("qssimd_selected_table"), 
                       tags$head(
                         tags$style("#qssimd_selected_table{color: grey;
                                    font-size: 12px;
                                    font-style: italic;
                                    padding-left: 15px;}"
                         )
                       ), # end of tags
                       dataTableOutput("qssimd_data"), style = "overflow-x: scroll; overflow-y: scroll;",
                ) # end of column
              ), # end of fluidRow
              
          linebreaks(1),
          
          ## Data download ----
          # Third step in cicerone guide    
          div(id ="qssimd_download_guide",
              fluidRow(
                column(3,
                       downloadButton("qssimd_download",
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
   
   
   