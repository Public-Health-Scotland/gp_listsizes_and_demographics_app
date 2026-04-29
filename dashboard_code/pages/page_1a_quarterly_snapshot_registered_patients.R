####################### Page 1a  #######################
############## QUARTETLY SNAPSHOT REGISTERED PATIENTS  #############

tabPanel(
  
  title = "Registered Patients",
  
  # Intro and tab structure----
  fluidRow(
    column(11,
    
      h1(paste0("Registered Patients as at ", quarter_name)),
      
      div( style = "border-style: solid; 
                       border-color: white; 
                       border-radius:8px; 
                       background-color: white;
                       padding:9.5px;
                       border:1px solid rgba(0,0,0,0.15);",
           HTML("This page shows the number of patients registered with GP practices across 
           Scotland per 5-year age group and sex at the latest available quarter. <br>
                Data Source: Community Health Index (CHI) database <br><br>
                <b>Notes:</b> <ul>
                <li> New to patient register refers to patients who 
                are newly registered with a GP practice in Scotland and New to practice refers to patients who have transferred from one Scottish GP practice to another.</li> 
                <li>Total figures for Scotland include patients registered with special practices. Therefore the sum of smaller demographic groups will not match. </li>
                <li> * Indicates values that have been suppressed due to the potential risk of disclosure and to help maintain confidentiality.</li></ul>")
      ),
      linebreaks(1),
      
      # add the below for the guide button placement
      use_cicerone(),
      
#      actionButton(
#        "qsrp_guide", 
#        "Click here for a guided tour of the page"),
      
      actionButton(
        "qsrp_plot_description",
        label = "Plot description",
        icon = icon("chart-line"),
        class = "down"),
      
      bsModal(
        "qsrp_plot_description_b",
        "Quarterly Snapshot: Registered Patients",
        "qsrp_plot_description",
        textOutput("plot_description_rp_text")
        )
    ),
  ),
  
  
  linebreaks(1),
                           
   # Filters ----
   sidebarLayout( 
     sidebarPanel(width = 3,
       
       # Set up the main landmark for the page
       # Important for accessibility
       HTML("<main>"),
       
       ## Data type ---- 
       # div id is necessary for cicerone guide 
       div(id = "metric_guide", 
           
           fluidRow(
             
             column(10,
                    selectizeInput(
                      "select_metric_rp",
                      HTML("<b>Metric</b>"),
                      choices = c("Count" = "Count",
                                  "Rate per 100 Patients" = "Rate")
                    ), # end of selectizeInput
             ), # end of column
             column(2,
                    actionButton(
                      "metric_info",
                      label = "",
                      icon = icon("info"),
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    bsModal(
                      "metric_info_b",
                      "Metric",
                      "metric_info",
                      qs_info_buttons[["Count or rate"]])
             ) # end of column
           ) # end of fluidRow
       ),
       ## Geographical area ----
       div(id = "geographical_area_guide", 
           
           fluidRow(
             column(10,
                    selectizeInput(
                      "geographical_area_rp",
                      HTML("<b>Geographical Area</b>"),
                      choices =  c("Scotland",
                                   "Health Board",
                                   "HSCP",
                                   "Cluster",
                                   "Practice")),
             ), # end of column
             column(2,
                    
                    actionButton(
                      "geographical_area_info",
                      label = "",
                      icon = icon("info"), 
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    bsModal(
                      "geographical_area_info_b",
                      "Geographical area",
                      "geographical_area_info",
                      qs_info_buttons[["Area"]])
                    ) # end of column
             ) # end of fluidRow 
       ), # end of div

       ## Area 1 ----
       div(id = "conditional_filter_1_rp_guide", 
           class = "conditional_filter_qs",
           fluidRow(
             
             column(10,
                    uiOutput("conditional_filter_1_rp")
                    ), # end of column
             column(2,
                    actionButton(
                      "area_1_info_qs_rp",
                      label = "",
                      icon = icon("info"),
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    #uiOutput("conditional_button_1_rp"),
                
                    bsModal(
                      "Area_1_info_b",
                      "Area 1",
                      "area_1_info_qs_rp",
                      textOutput("conditional_button_1_rp_text"))#
                      #       qs_info_buttons[["Area 1"]])
             ) # end of column
           ) # end of fluidRow
       ), # end of div
       
       ## Area 2 ----
       div(id = "conditional_filter_2_rp_guide",
           fluidRow(
             
             column(10,
                    uiOutput("conditional_filter_2_rp")
                    ), # end of column
             column(2,
                    actionButton(
                      "area_2_info_qs_rp",
                      label = "",
                      icon = icon("info"),
                      class = "down",
                      style = "margin-left: -20px;"),
                    
                    bsModal(
                      "Area_2_info_b",
                      "Area 2",
                      "area_2_info_qs_rp",
                      textOutput("conditional_button_2_rp_text"))
                      #qs_info_buttons[["Area 2"]])
             ) # end of column
           ) # end of fluidRow
       ), # end of div

             linebreaks(1),
             

       # Info boxes ----
       ## Area info ----
       fluidRow(
             column(12,
                infoBoxOutput(width = 12, 'info_area_rp')
         )
       ) # end of fluidrow
       ),# end of side bar panel

       ## Value boxes ----
       mainPanel(
             fluidRow(
           infoBoxOutput('total_ls_rp', width = 3),
           infoBoxOutput('patient_movement', width = 3),
           infoBoxOutput('over65', width = 3),
           infoBoxOutput('carehome', width = 3),
           class = 'data_boxes_rp'),
           linebreaks(1),
           
           div(style = "border-style: solid; 
                      border-color: gray; 
                      border-radius:8px; 
                      padding:9.5px;
                      border:1px solid rgba(0,0,0,0.15);",    
              # Plot ----

              fluidRow(
                column(10,
                       div(id ="qsrp_plot_guide",
                           div(
                             style = "position:relative",

                             uiOutput("qsrp_plot_header"),
                             uiOutput("qsrp_selected_plot"),

                             tags$head(
                               tags$style("#reminder_qsrp_selected_plot{
                                          color: grey;
                                          font-size: 12px;
                                          font-style: italic;
                                          padding-left: 15px;}")
                             ), # end of tags
                             withSpinner(plotlyOutput("registered_patients_ls")),
                       ) # end of div
                       )
                ),
                column(2,
                       div(uiOutput("add_areas"))),
              ),
         ),
         linebreaks(1),
         
         div(style = "border-style: solid; 
                      border-color: gray; 
                      border-radius:8px; 
                      padding:9.5px;
                      border:1px solid rgba(0,0,0,0.15);",
             
              # Data table ----
              fluidRow(
                column(12,
                       uiOutput("qsrp_table_header"), 
                       uiOutput("qsrp_selected_table"), 
                       
                       tags$head(
                         tags$style("#qsrp_selected_table{
                                    color: grey;
                                    font-size: 12px;
                                    font-style: italic;
                                    padding-left: 15px;}")
                       ), # end of tags
                )
                
                ## Data download ----
                ),
             dataTableOutput("qsrp_data"), style = "overflow-x: scroll; overflow-y: scroll;",
             
             linebreaks(1),
              
              # third step in cicerone guide    
              div(id ="qsrp_downlaod_guide",
                  fluidRow(
                    column(3,
                           downloadButton("qsrp_download",
                                          "Download data")
                    )
                  ),

                   )
              
         
         )
         
       )
     ), # end sidebarLayout
  
     linebreaks(2)
   ) 
