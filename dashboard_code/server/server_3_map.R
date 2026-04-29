##########################################################
# server_3_map.R
# Output Review Dashboard
# Original author(s): Ryan Conway
# Original date: 2025-08

# Calls in modular server scripts for creating plots in the maps tab
##########################################################
#TODO update with map plots

output$mapfunction <- renderLeaflet({
  
  leaflet(options = leafletOptions(zoomControl = FALSE,
                                   minZoom = 6,maxZoom = 14)) %>%
    addProviderTiles(providers$OpenStreetMap.Mapnik) %>%
    setView(lng = -4.12, lat = 57.0677, zoom = 7)  %>%   
    htmlwidgets::onRender("function(el, x) {
                      L.control.zoom({ position: 'topright' }).addTo(this)    }")
})
    observeEvent(input$area_type_map, {
      
      if("Select area" %in% input$area_type_map){
        leaflet("mapfunction")
      } 
      else {  observeEvent(input$age_group_map, {
          
          if("Select age group" %in% input$age_group_map){
            leaflet("mapfunction")
            
          } else {  
            dataMap <- map_rp %>%
              filter(age_group == input$age_group_map,
                     area_type == input$area_type_map,
                     sex == "All")
            
            markers1 <- practice_marker %>%
              filter(age_group == input$age_group_map,
                     sex == "All") %>%
              left_join(select(practice_details, practice_code, address_line2, address_line3, postcode))
            
            #selectedNHSBoard <- reactive({
            if (input$area_type_map == "Health Board") {
              df1 <-dataMap %>%
                filter(area_type == "Health Board") %>%
                distinct() %>%
                arrange(area_type) %>%
                mutate(area_type=as.factor(area_type)) %>%
                rename("HBCode" = "area_code")
              
              ShapeFile <- ShapeFileHB
              ShapeFile <- merge(ShapeFile, df1)
              ShapeFile <- subset(ShapeFile, ShapeFile$list_size>=0)
              
              colourpal <- colorNumeric(mapPal, domain = ShapeFile$list_size)
              
              mytext=paste("<b>", ShapeFile$area_name, "<b/>", "<br>",
                           "This NHS Board has a list size of ", ShapeFile$list_size, ".", "<b/>") %>%
                lapply(htmltools::HTML)
              
            }  else if(input$area_type_map == "HSCP") {
              df1 <-dataMap %>%
                filter(area_type == "HSCP")  %>%
                distinct() %>%        
                arrange(area_type) %>%
                mutate(area_type = as.factor(area_type)) %>%
                rename("HSCPCode" = "area_code")
              
              ShapeFile <- ShapeFileHSCP
              ShapeFile <- left_join(ShapeFile, df1)
              ShapeFile <- subset(ShapeFile, ShapeFile$list_size>=0)
              
              colourpal <- colorNumeric(mapPal, domain = ShapeFile$list_size)
              
              mytext=paste('<b>', ShapeFile$area_name, '<b/>', '<br>',
                           "This HSCP has a list size of ", ShapeFile$list_size,".",'<b/>') %>%
                lapply(htmltools::HTML)
            }
            
            leafletProxy("mapfunction", data = ShapeFile) %>%
              clearShapes() %>%
              clearControls() %>% 
              addPolygons(fillColor = ~colourpal(list_size),
                          fillOpacity = 0.7,
                          color = "#2e2e30",
                          stroke = T,
                          weight = 2,
                          highlightOptions = highlightOptions(color = "black", weight = 2,
                                                              bringToFront = TRUE),
                          label = mytext,
                          labelOptions = labelOptions(
                            style = list("font-weight" = "normal", padding = "3px 8px"),
                            textsize = "13px",
                            direction = "auto")) %>%
              addLegend("bottomright", pal = colourpal, values = ~list_size,
                        title = "List size",
                        opacity = 0.7) %>% 
              addMarkers(data = markers1, ~longitude, ~latitude,
                         popup = paste("<b>",markers1$practice_code_name, "</b> <br>",
                                       markers1$address_line2, "<br>",
                                       markers1$address_line3, "<br>",
                                       markers1$postcode, "<br>",
                                       "The list size for ages", markers1$age_group, "is", markers1$practice_ls, "."),
                         labelOptions = labelOptions(noHide = T,
                                                     textsize = "15px"),
                         group = "Practices",
                         clusterOptions = markerClusterOptions(spiderfyDistanceMultiplier=1.5)) %>%
              addLayersControl(overlayGroups = c("Practices"),
                               options = layersControlOptions(collapsed = FALSE)) %>%
              hideGroup("Practices")
            
          } # observe event geography else statement
        }) # observe event geography
        }
      }) # observe event geography
       # observe event disease else statement

