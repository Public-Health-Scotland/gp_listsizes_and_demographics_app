####################### Page 2  #######################
############## TENDS PAGES  #############

page_2_trends <- 
  
  tabsetPanel(
    
    source(file.path("pages/page_2a_trends_registered_patients.R"),
           local = TRUE)$value,
    
    source(file.path("pages/page_2b_trends_number_practices.R"),
           local = TRUE)$value,

    source(file.path("pages/page_2c_trends_change_age_sex.R"),
           local = TRUE)$value
    ) # end of tabsetPanel