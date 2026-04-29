####################### Page 1  #######################
############## QUARTERLY SNAPSHOT PAGES #############

page_1_quarterly_snapshot <- 
  
  tabsetPanel(
    shinyjs::useShinyjs(),
    
    source(file.path("pages/page_1a_quarterly_snapshot_registered_patients.R"),
           local = TRUE)$value,
    
    source(file.path("pages/page_1b_quarterly_snapshot_SIMD.R"),
           local = TRUE)$value,

    source(file.path("pages/page_1c_quarterly_snapshot_UR.R"),
           local = TRUE)$value,
    
    ) # end of tabsetPanel