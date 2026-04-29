##########################################################
# server.R
# Output Review Dashboard
# Original author(s): Ryan Conway
# Original date: 2025-08
##########################################################

function(input, output, session) {
  
  # PRA -----
  # Uncomment res_auth
  # call the server part
  # check_credentials returns a function to authenticate users
  
  # res_auth <- secure_server(
  #   check_credentials = check_credentials(credentials)
  # )
  # 
  # output$auth_output <- renderPrint({
  #   reactiveValuesToList(res_auth)
  # })
  
  # Tab navigation
  observeEvent(input$link_to_qs, {
    updateTabsetPanel(session, "intabset", "qs")
  })
  
  observeEvent(input$link_to_trend, {
    updateTabsetPanel(session, "intabset", "trend")
  })
  
  observeEvent(input$link_to_map, {
    updateTabsetPanel(session, "intabset", "map")
  })
  
  observeEvent(input$link_to_datadownload, {
    updateTabsetPanel(session, "intabset", "datadownload")
  })
  
  # CALL SERVER SCRIPTS

  source(file.path("server/server_intro_page.R"), local = TRUE)$value 
  
  source(file.path("server/server_1_quarterly_snapshot.R"), local = TRUE)$value
  
  source(file.path("server/server_2_trends.R"), local = TRUE)$value
  
  source(file.path("server/server_3_map.R"), local = TRUE)$value

  source(file.path("server/server_4_data_downloads.R"), local = TRUE)$value

}
 