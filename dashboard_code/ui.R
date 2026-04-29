##########################################################
# ui.R
# Output Review Dashboard 
# Original author(s): Ryan Conway
# Original date: 2025-08
#TODO go through this script and remove all previous dashboard references
##########################################################

#' Add js code to make tabs accessible but changing tabindex attribute to 0 
#' when it is automatically set to "-1" as per this stackoverflow answer:
#' https://stackoverflow.com/questions/76850709/how-to-modify-the-tabindex-in-r-shiny
js <- "
var observer = new MutationObserver(function(mutations) {
    mutations.forEach(function(mutation) {
        var attributeValue = $(mutation.target).prop(mutation.attributeName);
        if (mutation.attributeName === 'tabindex' && attributeValue == '-1') {
            $(mutation.target).prop(mutation.attributeName, '0');
        }
    });
});

$('*').each(function() {
    observer.observe(this, {
        attributes: true
    });
});
"
useShinyjs()

############# CALL UI SCRIPTS ############################
source(file.path("pages/about.R"), local = TRUE)$value

# Page 1
source(file.path("pages/page_1_quarterly_snapshot.R"), local = TRUE)$value

# Page 2
source(file.path("pages/page_2_trends.R"), local = TRUE)$value

# Page 3 
source(file.path("pages/page_3_map.R"), local = TRUE)$value

# Data pages

source(file.path("pages/page_4_data_downloads.R"), local = TRUE)$value

##########################################################
# UI
# PRA ----
# INCLUDE NEXT LINE FOR PASSWORD AUTHORISATION
# ui <- fluidPage(

################################################################################

  tagList(
    # Set the language of the page - important for accessibility
    tags$html(lang = "en"),
    
    # Set the header styling before navbarPage() so can reset header attributes
    # within navbarPage() to allow tabbing through menus for accessibility
    header = tags$div(
      # CSS stylesheet
      includeCSS("www/styles.css"), 
      tags$link(rel = "shortcut icon",
                # Icon for browser tab
                href = "favicon_phs.ico")), 
    tags$style(".footer{position:fixed;bottom:0; width:100%;}"),
    # Code for the footer
      footer = tags$div(
        class = "footer",
        # html file containing landing page links
        htmlTemplate("www/bottom_links.html") 
        ),
    
    # CSS for making the footer either stick to the bottom of the screen OR
    # appear under the content after scrolling down to the bottom
      tags$style(
          "html {
             position: relative;
             min-height: 100%;
           }
           body {
             margin-bottom: 150px; /* Margin bottom by footer height */
           }
           .footer {
             position: absolute;
             bottom: 0;
             width: 100%;
             height: 150px; /* Set the fixed height of the footer here */
           }"),
    
    # Place 2nd tags$style inside div(). Adding tags$style inside navbarPage()
    # creates a page with the code displayed which could cause accessibility
    # issues hence the div() workaround to allow 2 tags$style to be set
    div(tags$style(
  #Styling for infoboxes
      HTML(".info-box {
           border-style: solid; 
           border-color: gray; 
           border-radius:8px; 
           padding:9.5px;
           border:1px solid rgba(0,0,0,0.15);
      }
           .info-box .info-box-text {
           font-weight: bold;
           color: var(--phs-purple);
           }
           "),
      
      # Specify most recent fontawesome library - change version as needed
      "@import url(https://use.fontawesome.com/releases/v6.1.2/css/all.css);")),

    navbarPage( 
      # id used for jumping between tabs
      id = "intabset", 
      
      # Use js  defined above to set the tab attributes for the header
      header = tags$script(HTML(js)),
      
      title = div(
        tags$a(img(src = "phs-logo.png", 
                   height = 40),
               href = "https://www.publichealthscotland.scot/",
               target = "_blank"),
        style = "position: relative; top: -11px;"),
      
      # Title for browser tab
      windowTitle = "General Practice List Sizes and Demographics",

      
  ##############################################.
  # INTRO PAGE ----
  ##############################################.
  about,
  
  ##############################################.
  # QUARTERLY SNAPSHOT ----
  ##############################################.
  
  tabPanel("Quarterly Snapshot",
            value = "qs",
            icon = icon_no_warning_fn("magnifying-glass-chart"),
            page_1_quarterly_snapshot
            ), # end of tabPanel
  
  ##############################################.
  # TRENDS ----
  ##############################################.
  
  tabPanel("Trends",
           value = "trend",
             icon = icon_no_warning_fn("chart-line"),
           page_2_trends         
  ), # end of tabPanel

  ##############################################.
  # MAP ----
  ##############################################.
  
  page_3_map,


  # ##############################################.
  # # DATA DOWNLOADS ----
  # ##############################################.
  #
  page_4_data_downloads,
  
  ) # navbarPage
  
  ) # taglist

# PRA ----
# INCLUDE NEXT TWO LINES FOR PASSWORD AUTHORISATION
# ) # end ui fluidpage
# ui <- secure_app(ui, choose_language = TRUE)


### END OF SCRIPT ###
