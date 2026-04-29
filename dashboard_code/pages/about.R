
####################### Intro Page  ########################
 about <- tabPanel(
   
   title = "About",
   icon = icon_no_warning_fn("circle-info"),
   value = "intro",
   
   sidebarLayout(
     sidebarPanel(width = 3,
                  radioGroupButtons("home_select",
                                    choices = c("About", "Using the dashboard", "Notes", "Updates", "Other info", "Accessibility", "Contact"),
                                    #home_list defined in setup
                                    status = "primary",
                                    direction = "vertical", justified = T)),
     
     mainPanel(width = 9,
               # About tab ----
               conditionalPanel(
                 condition= "input.home_select == 'About'",
                 tagList(h1(tags$b("General Practice List Sizes and Demographics")),
                         
                         linebreaks(1),
                         
                         HTML(paste0("This Public Health Scotland dashboard presents 
                         information on the number of GP practices in Scotland and 
                         the number of patients registered at these practices. 
                         It includes statistics on practice list sizes by age, sex, 
                         deprivation and urban-rural classification, as well as 
                         quarterly and annual trends. The data can be viewed for 
                         the whole of Scotland, or specific NHS Boards, 
                         Health and Social Care Partnerships (HSCPs), GP clusters, or GP practices. <br><br> 
                         
                         This publication replaces the previous quarterly 
                         General Practice Demographics release and the annual 
                         GP Practice List Sizes release, bringing together all 
                         available information on GP practice list sizes. <br><br>
                         
                         Data is presented across several different tabs. The ", actionLink("link_to_qs", "Quarterly Snapshot"), " tab allows you to view in-depth 
                         breakdowns of the data for the most recent quarter by different demographic groups. 
                         Each breakdown can be viewed in counts (i.e. the total number of people in each group) 
                         or a rate (i.e. how many out of every 100 registered patients in an area are in each group). 
                         It is possible to compare two different areas from the same geographical level (e.g. two different NHS Boards).<br><br> 
                         
                         The ", actionLink("link_to_trend", "Trends")," tab shows how general practice list sizes have changed in Scotland over several quarters and years. 
                         On this tab it is possible to view the total number of registered patients at each geographic level 
                         for different sexes and age groups, the change in the age-sex profile of an area over time, 
                         and how the number of practices in Scotland or a specific HSCP or NHS Board has changed over time.<br><br> 
                         
                         The ", actionLink("link_to_map", "Map")," tab shows the number of patients across each 
                         HSCP and NHS Board displayed on a map, in addition to the 
                         location of practices within Scotland.<br><br>
                         
                         The ", actionLink("link_to_datadownload", "Data Downloads")," tab allows you to download the data underlying the visualisations in other 
                         parts of the dashboard, allowing you to perform bespoke analysis of the data.<br><br> 
                         
                         If you have any issues using this visualisation, questions regarding the data, 
                         or would like to provide feedback, please contact us at:", tags$b(tags$a(href = "mailto:phs.generalpractice@phs.scot",
                                "phs.generalpractice@phs.scot", 
                                class="externallink")),"<br><br>
                         <b>Note: Please ensure you have an up-to-date internet browser for this visualisation to display correctly.</b> " )),
                         
                         linebreaks(1)
                         
                        ) # end tagList
                 
                 ), # end conditionalPanel
               
               # Using the dashboard ----
               
               conditionalPanel(
                 
                 condition = "input.home_select == 'Using the dashboard'",
                 
                 tags$h3("Using the dashboard"),
                 
                 tags$h4("Interacting with the dashboard"),
                 
                 p("This dashboard was created to allow for an interactive exploration of the data. 
                 The following provides an overview of how to use the dashboard.
                   Click on the tabs at the top of the page to navigate through the dashboard."),
                 
                 # try including cicerone guide
                 
                 tags$h4("Quarterly Snapshot"),
                 
                 p("This provides data for the most recent quarter. 
                   The data can be viewed for the whole of Scotland, or specific 
                   NHS Boards, Health and Social Care Partnerships (HSCPs), GP clusters, or GP practices. 
                   Information is provided for general practice list sizes and can be filtered by 
                   age, sex, SIMD decile, and urban-rural classification. "),
                 
                 tags$h4("Trends"),
                 
                 p("This provides practice list sizes and number of practices trend data. 
                   There is the option to select Quarterly trend data which provides the 
                   previous 10 quarters of data or there is the option to select 
                   Annual trend data which provides annual data points from April 2019. 
                   The data can be viewed for the whole of Scotland, specific NHS Boards, 
                   Health and Social Care Partnerships (HSCPs), GP clusters, or GP practices."),
                 
                 tags$h4("Map"),
                 
                 p("This provides a visual representation of practices within Scotland."),
                 
                 tags$h4("Data Downloads"),
                 
                 p("This provides the functionality to download data by different 
                   demographic groups in terms of age, sex, SIMD decile, and urban-rural classification. 
                   Please note that there are specific age splits available within this tab allowing you to 
                   perform bespoke analysis of the data (i.e. 0-17, 18-64, 65+ for registered patients in the latest quarter)."),
                 
                 ), # end conditionalPanel
               # Notes ----
               conditionalPanel(
                 condition= "input.home_select == 'Notes'",
                 tagList(h3(tags$b("Notes")),
                         
                         linebreaks(1),
                         
                         h3(tags$b("Data and data sources")),
                         h4(tags$b("Registered patients")),
                         HTML(paste0("Number of registered patients in Scotland is calculated
                         from the ",a(href = "https://publichealthscotland.scot/resources-and-tools/health-intelligence-and-data-management/chi-linkage-and-indexing-chili/about-the-chi-linkage-and-indexing-team-chili/community-health-index-chi/",
                                     "Community Health Index (CHI)",target = "_blank"),
                         ". The CHI population is based on patients registered at GP practices 
                         and it is the population to which GPs will refer when considering the 
                         services they provide to their patients. The number of people registered in GP practices 
                                     is larger than the Scottish population by approximately 500,000 
                                     as estimated by the National Records of Scotland (NRS). 
                                     This is due to list size inflation caused by factors such as 
                                     people not de-registering with their GP after moving outwith the 
                                     UK or not registering with a new GP if moving within the UK. 
                                     For example, students moving from Scotland. 
                                     For more information please see Appendix 1 of the previous ", 
                                    a(href = "https://www.publichealthscotland.scot/publications/general-practice-gp-practice-list-sizes/general-practice-gp-practice-list-sizes-2013-to-2023/",
                                      "GP Practice List Sizes",target = "_blank"), " publication.<br>")),
                         HTML(paste0("Please note that patients in atypical 
                                     practices have been excluded from all demographics 
                                     groups and are only included in the total Scotland figures. 
                                     Therefore the total registered patients of demographics groups 
                                     and Scotland as a whole will differ.")),
                         linebreaks(1),
                         h4(tags$b("Deprivation")),
                         HTML(paste0("Figures are based on the Scottish Index of Multiple Deprivation (SIMD) 
                         2020 deciles. SIMD 1 represents the most deprived decile and 
                         SIMD 10 represents the least deprived.
                         The Scottish Government occasionally reviews levels across Scotland, as such areas can shift from one 
                         decile to another over time. For further information on SIMD please visit the 
                         Scottish Governments webpage on ", 
                                     a(href = "https://www.gov.scot/collections/scottish-index-of-multiple-deprivation-2020/",
                                       "Scottish Index of Multiple Deprivation",target = "_blank"),".")),
                         linebreaks(1),
                         h4(tags$b("Urban Rural Classification")),
                         HTML(paste0("Figures are based on the Scottish Government Urban Rural Classification 2022. Class 1 
                         represents Large Urban Areas and Class 8 represents Very Remote Rural areas.
                         The Scottish Government occasionally reviews classifications across Scotland, as such areas can shift from one 
                         class to another over time. For further information on Urban Rural Classification please visit the 
                         Scottish Governments webpage on ", 
                                     a(href = "https://www.gov.scot/publications/scottish-government-urban-rural-classification-2022/",
                                       "Urban Rural Classification",target = "_blank"),".")),
                         linebreaks(1), 
                         h4(tags$b("Practices")),
                         HTML(paste0("Information on GP practices is collated and recorded 
                                     routinely in the administrative database National Primary Care Clinicians Database (NPCCD) 
                                     by NHS Boards in line with regulatory and operational requirements. 
                                     This information is considered to have a high degree of overall accuracy. For more information 
                                     on the database please visit ", 
                                     a(href = "https://publichealthscotland.scot/resources-and-tools/health-intelligence-and-data-management/national-data-catalogue/national-datasets/search-the-datasets/national-primary-care-clinicians-database-npccd/",
                                       "National Primary Care Clinicians Database (NPCCD)",target = "_blank"),".")),
                         linebreaks(1),
                         h4(tags$b("Care home")),
                         HTML(paste0("Care home residence is determined by an 
                         individual’s registered address in the CHI database.
                         Please note that differences with other data sources may 
                         occur for a range of reasons such as people not keeping 
                         their address up-to-date with their GP, or a new care home 
                         not being detected as such in the CHI database.")),
                         linebreaks(1),
                         h3(tags$b("Early access details")),
                         h4(tags$b("Early access for management information")),
                         HTML(paste0("These statistics will also have been made 
                                     available to those who needed access to 
                                     ‘management information’, i.e. as part of 
                                     the delivery of health and care."))
                         
                 ) # end tagList
                 
               ), # end conditionalPanel
               
               # Dashboard updates ----
               conditionalPanel(
                 condition = "input.home_select == 'Updates'",
                 tags$h3("Dashboard updates"),
                 linebreaks(1),
                 HTML(paste0("28/04/2026 - Added geographical comparison to quarterly snapshot rate plot.
                             Update of annual trend data."))),
                 
                 #DT::dataTableOutput("dt_updates") %>% 
                 #  withSpinner()
                 #), # end conditionalPanel
               
               # Publications/resources ----
               conditionalPanel(
                 
                 condition = "input.home_select == 'Other info'",
                 
                 tags$h3("Other resources"),
                 HTML(paste0("This page contains links to other General Practice publications and data.<br>")),
                 linebreaks(1),
                 tags$li(a(href = "https://publichealthscotland.scot/publications/general-practice-in-hours-activity-visualisation/",
                           "General Practice Activity",
                           target = "_blank")),
                 
                 tags$li(a(href = "https://publichealthscotland.scot/publications/general-practice-disease-prevalence-data-visualisation/",
                           "Disease Prevalence in General Practice",
                           target = "_blank")),
                 
                 tags$li(a(href = "https://publichealthscotland.scot/publications/nhs-payments-to-general-practice/",
                           "NHS Payments to General Practice",
                           target = "_blank")),
                 
                 tags$li(a(href = "https://turasdata.nes.nhs.scot/data-and-reports/official-workforce-statistics/?pageid=1243",
                           "General Practice Workforce",
                           target = "_blank"))
                 
                 ), # end conditionalPanel
               
               # Accessibility ----
               
               conditionalPanel(
                 
                 condition= "input.home_select == 'Accessibility'",
                 
                 h3("Accessibility"),
                 
                 p("This website is run by ",
                   a(href = "https://www.publichealthscotland.scot/",
                     "Public Health Scotland,",
                     target = "_blank"), 
                     
                     " Scotland's national organisation for public health. Formed 
                     on 1 April 2020, Public Health Scotland is currently 
                     reviewing its web estate. Public Health Scotland is 
                     committed to making its website accessible, in accordance 
                     with the Public Sector Bodies (Websites and Mobile 
                     Applications) (No. 2) Accessibility Regulations 2018."),
                 
                 p(a(href = "https://mcmw.abilitynet.org.uk/", "AbilityNet",
                     target = "_blank"),
                   
                   " has advice on making your device easier to use if you have 
                   a disability."),
                 
                 h4("How accessible this website is"),
                 
                 p("This site has not yet been evaluated against WCAG 2.1 level 
                   AA."),
                 
                 h4("Reporting any accessibility problems with this website"),
                 
                 p("If you wish to contact us about any accessibility issues you
                   encounter on this site, please email ",
                  tags$b(tags$a(href = "mailto:phs.generalpractice@phs.scot",
                                "phs.generalpractice@phs.scot", 
                                class="externallink")),
                  "."),
                 
                 h4("Enforcement procedure"),
                 
                 p("The Equality and Human Rights Commission (EHRC) is 
                 responsible for enforcing the Public Sector Bodies (Websites 
                 and Mobile Applications) (No. 2) Accessibility Regulations 2018 
                 (the ‘accessibility regulations’). If you’re not happy with how 
                   we respond to your complaint, contact the", 
                   a("Equality Advisory and Support Service (EASS).",
                     href = "https://www.equalityadvisoryservice.com/",
                     target = "_blank"))
                 ),
               
               # Contact ----  
               
               conditionalPanel(
                 
                 condition= "input.home_select == 'Contact'",
                 
                 h3("Contact us"),
                 
                 p("If you have any questions or feedback regarding this 
                   dashboard or any information contained within it, please 
                   contact us at: ",
                   
                   tags$b(tags$a(href = "mailto:phs.generalpractice@phs.scot",
                                 "phs.generalpractice@phs.scot",
                                 class = "externallink")),
                   
                   " and we will be happy to help."),
                 
                 ) # end conditionalPanel
               ) # end mainPanel
     ) # end sidebarLayout
   
   ) # end tabpanel 
