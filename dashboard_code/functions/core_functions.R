#' ####################### Plot Functions #######################

####################### Core functions #######################

# Add n linebreaks
linebreaks <- function(n){HTML(strrep(br(), n))}

# Remove warnings from icons
icon_no_warning_fn = function(icon_name) {

  icon(icon_name, verify_fa = FALSE)

}


# Rate plot registered patients where one area is selected

rp_rate_plot_one <- function(data) {

  
  plot_ly(data = data) %>%
    #add_bars(data = data, x=~`age_group`, y=~`rate`, 
    #         textposition = 'none', type = "bar", orientation = "v", 
    #         marker = list(color = "#3F3685"),
    #         hovertemplate = paste(" Age: %{x}<br>","Rate: %{y}"))
    #Layout
    layout(annotations = list(),
           barmode = "group", 
           title = paste0("Percentage of patients per age group as at ", quarter_name),
           yaxis = list(title = "Percentage (%)", rangemode="tozero", fixedrange=TRUE),
           xaxis = list(title = "Age group", fixedrange=FALSE, tickangle = 0),
           font = list(family = 'Arial, sans-serif'), # Font
           margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
    config(displaylogo = F)
}

# Rate plot registered patients where two areas are selected
rp_rate_plot_two <- function(data){
  
  plot_ly(data = data) %>%
    add_bars(data = data, x=~`age_group`, y=~`rate`, color=~`name`,
             textposition = 'none', type = "bar", orientation = "v", 
             colors = c("#9B4393", "#3F3685"),
             hovertemplate = paste(" Age: %{x}<br>","Rate: %{y}")) %>% 
    #Layout
    layout(annotations = list(),
           title = paste0("Percentage of patients per age group as at ", quarter_name),
           barmode = "group", 
           yaxis = list(title = "Percentage (%)", rangemode="tozero", fixedrange=TRUE),
           xaxis = list(title = "Age group", fixedrange=FALSE, tickangle = 0),
           font = list(family = 'Arial, sans-serif'), # Font
           margin = list(pad = 4, t = 50, r = 30)) %>%   # margin-paddings
    config(displaylogo = F)
}


