##########################################################
# server_2_trends.R
# Output Review Dashboard
# Original author(s): Ryan Conway
# Original date: 2025-10

# Calls in modular server scripts for creating plots in the trends tab
##########################################################
 #TODO update with trend plots

source(file.path("server/server_2a_trends_registered_patients.R"),
       local = TRUE)$value

source(file.path("server/server_2b_trends_number_of_practices.R"),
       local = TRUE)$value

source(file.path("server/server_2c_trends_change_age_sex.R"),
       local = TRUE)$value
