##########################################################
# Global.R
# Output Review Dashboard
# Original author(s): Ryan Conway
# Original date: 2025-08
##########################################################
####################### Setup ########################

# Load packages ----------------------------------------------------------------
## Shiny packages ----
library(shiny)
library(shinycssloaders)
library(shinyWidgets)
library(shinydashboard)
library(shinydashboardPlus)
library(shinyBS)
library(shinymanager)
library(shinyjs)
library(DT)
library(zoo)
library(flextable)
library(readxl)
library(gridExtra)
library(tidyverse)
library(janitor)
library(openxlsx) # For writing to excel workbook
library(huxtable) # For formatting excel tables
library(NestedMenu) # multi level drop down menu
library(glue)
library(arrow) # For reading in parquet files
library(leaflet) # interactive maps
library(sf) # geospatial package
library(leaflet.extras) 
library(magrittr)
# parquet files are recommended for shiny to reduce app loading times
# https://www.jumpingrivers.com/blog/arrow-rds-parquet-comparison/

# For creating local reports
library(rmarkdown)
library(readr)         # For "read_csv"
library(lubridate)     # For dates
library(xfun)          # For spelling out numbers
library(english)       # For spelling out ordinal numbers
library(knitr)         # For chunk settings
#library(tinytex)       # For Latex
library(kableExtra)

## Plotting packages ----
library(plotly)

## PHS styling packages ----

# remotes::install_github("Public-Health-Scotland/phsstyles",
#                         upgrade = "never")
library(phsstyles)

# Quarterly update -------------------------------------------------------------

quarter <- "20260401"
quarter_name <-  str_c(month(ymd(quarter), label=TRUE), "-", 
                                      str_sub(quarter, 3, 4))

#publication_path <- paste0("/PHI_conf/PrimaryCare/GP List Sizes and Demographics/Data/", quarter, "/dashboard/")
publication_path <- paste0(here::here(), "/outputs/dashboard/")
# PRA --------------------------------------------------------------------------
# CREDENTIALS FOR PASSWORD PROTECTED DASHBOARD
# Uncomment for PRA

# credentials <- readRDS(".admin/credentials.rds")
# publication_path <- paste0("./data/dashboard/")

# Colours for plotting ---------------------------------------------------------

phscolours <- c(
  "#3F3685", "#9B4393", "#0078D4", "#83BB26", "#948DA3", "#1E7F84", "#6B5C85",
  "#C73918", "#655E9D", "#9F9BC2", "#C5C3DA", "#ECEBF3", "#AF69A9", "#CDA1C9",
  "#E1C7DF", "#F5ECF4", "#3393DD", "#80BCEA", "#B3D7F2", "#E6F2FB", "#9CC951",
  "#C1DD93", "#DAEBBE", "#F3F8E9", "#A9A4B5", "#CAC6D1", "#DFDDE3", "#F4F4F6",
  "#4B999D", "#8FBFC2", "#BCD9DA", "#E9F2F3", "#897D9D", "#B5AEC2", "#D3CEDA",
  "#F0EFF3", "#D26146", "#E39C8C", "#EEC4BA", "#F9EBE8")

plot_colours <- function(vector){
  colours <- c()
  for (i in seq_along(unique(vector))){
    colours <- c(colours, phs_colours(names(phs_colours())[i]))
  }
  return(colours)
}
# Palette for map
mapPal = c("#bcbddc", "#9e9ac8", "#807dba", "#6a51a3","#54278f","#3f007d")

# Get functions 
source(file.path("functions/core_functions.R"), local = TRUE)$value

# TODO work through these templates to make work with output review dashboard
source(file.path("xlsx_templates/info_button_texts.R"), local = TRUE)$value
source(file.path("xlsx_templates/guides.R"), local = TRUE)$value

# Plot settings ----------------------------------------------------------------

# Buttons to remove from plotly plots
bttn_remove <-  list('select2d', 'lasso2d', 'zoomIn2d', 'zoomOut2d',
                     'autoScale2d', 'toggleSpikelines', 'hoverCompareCartesian',
                     'hoverClosestCartesian')

# Load data --------------------------------------------------------------------

##### Quarterly Snapshot data #####
# Registered Patients
scotland_list_sizes_rp <- read_rds(paste0(publication_path, "scotland_ls", quarter, ".rds"))
hb_list_sizes_rp <- read_rds(paste0(publication_path, "hb_ls", quarter, ".rds"))
hscp_list_sizes_rp <- read_rds(paste0(publication_path, "hscp_ls", quarter, ".rds"))
cluster_list_sizes_rp <- read_rds(paste0(publication_path, "cluster_ls", quarter, ".rds"))
practice_list_sizes_rp <- read_rds(paste0(publication_path, "practice_ls", quarter, ".rds"))

# Registered patients Rate
scotland_list_sizes_rate <- read_rds(paste0(publication_path, "scotland_ls_rate", quarter, ".rds"))
hb_list_sizes_rate <- read_rds(paste0(publication_path, "hb_ls_rate", quarter, ".rds"))
hscp_list_sizes_rate <- read_rds(paste0(publication_path, "hscp_ls_rate", quarter, ".rds"))
cluster_list_sizes_rate <- read_rds(paste0(publication_path, "cluster_ls_rate", quarter, ".rds"))
practice_list_sizes_rate <- read_rds(paste0(publication_path, "practice_ls_rate", quarter, ".rds"))

# Registered patients for data download
scotland_list_sizes_dd <- read_rds(paste0(publication_path, "scotland_ls_lrggroups", quarter, ".rds"))
hb_list_sizes_dd <- read_rds(paste0(publication_path, "hb_ls_lrggroups", quarter, ".rds"))
hscp_list_sizes_dd <- read_rds(paste0(publication_path, "hscp_ls_lrggroups", quarter, ".rds"))
cluster_list_sizes_dd <- read_rds(paste0(publication_path, "cluster_ls_lrggroups", quarter, ".rds"))
practice_list_sizes_dd <- read_rds(paste0(publication_path, "practice_ls_lrggroups", quarter, ".rds"))

# SIMD
scotland_simd <- read_rds(paste0(publication_path, "scotland_simd", quarter, ".rds"))
hb_simd <- read_rds(paste0(publication_path, "hb_simd", quarter, ".rds"))
hscp_simd <- read_rds(paste0(publication_path, "hscp_simd", quarter, ".rds"))
cluster_simd <- read_rds(paste0(publication_path, "cluster_simd", quarter, ".rds"))
practice_simd <- read_rds(paste0(publication_path, "practice_simd", quarter, ".rds"))

# Urban/Rural
scotland_ur <- read_rds(paste0(publication_path, "scotland_urban_rural", quarter, ".rds"))
hb_ur <- read_rds(paste0(publication_path, "hb_urban_rural", quarter, ".rds"))
hscp_ur <- read_rds(paste0(publication_path, "hscp_urban_rural", quarter, ".rds"))
cluster_ur <- read_rds(paste0(publication_path, "cluster_urban_rural", quarter, ".rds"))
practice_ur <- read_rds(paste0(publication_path, "practice_urban_rural", quarter, ".rds"))

#### Trends data ####
# Registered Patients
trends_annual_scotland_list_sizes <- read_rds(paste0(publication_path, "annual_scot_", quarter, ".rds"))
trends_quarterly_scotland_list_sizes <- read_rds(paste0(publication_path, "quarterly_scot_q", quarter, ".rds"))

trends_annual_hb_list_sizes <- read_rds(paste0(publication_path, "annual_hb_", quarter, ".rds"))
trends_quarterly_hb_list_sizes <- read_rds(paste0(publication_path, "quarterly_hb_q", quarter, ".rds"))

trends_annual_hscp_list_sizes <- read_rds(paste0(publication_path, "annual_hscp_", quarter, ".rds"))
trends_quarterly_hscp_list_sizes <- read_rds(paste0(publication_path, "quarterly_hscp_q", quarter, ".rds"))

trends_annual_cluster_list_sizes <- read_rds(paste0(publication_path, "annual_cluster_", quarter, ".rds"))
trends_quarterly_cluster_list_sizes <- read_rds(paste0(publication_path, "quarterly_cluster_q", quarter, ".rds"))

trends_annual_practice_list_sizes <- read_rds(paste0(publication_path, "annual_practice_", quarter, ".rds"))
trends_quarterly_practice_list_sizes <- read_rds(paste0(publication_path, "quarterly_practice_q", quarter, ".rds"))

# Number of Practices
trends_scotland_practice_no <- read_rds(paste0(publication_path, "no_practices_scot_", quarter, ".rds"))
trends_hb_practice_no <- read_rds(paste0(publication_path, "no_practices_hb_", quarter, ".rds"))
trends_hscp_practice_no <- read_rds(paste0(publication_path, "no_practices_hscp_", quarter, ".rds"))

# Care home data
ch_trend_scotland <- read_rds(paste0(publication_path, "care_home_scotland_chi_trend", quarter, ".rds"))
ch_trend_hb <- read_rds(paste0(publication_path, "care_home_hb_chi_trend", quarter, ".rds"))
ch_trend_hscp <- read_rds(paste0(publication_path, "care_home_hscp_chi_trend", quarter, ".rds"))
ch_trend_cluster <- read_rds(paste0(publication_path, "care_home_cluster_chi_trend", quarter, ".rds"))
ch_trend_practice <- read_rds(paste0(publication_path, "care_home_practice_chi_trend", quarter, ".rds"))
#### Map data ####

map_rp <- read_rds(paste0(publication_path, "map_data_", quarter, ".rds"))
practice_marker <- read_rds(paste0(publication_path, "practice_marker_data_", quarter, ".rds"))

#### Info box data ####
practice_details <- read_rds(paste0(publication_path, "practice_info", quarter, ".rds"))
cluster_details <- read_rds(paste0(publication_path, "cluster_info", quarter, ".rds"))
hscp_details <- read_rds(paste0(publication_path, "hscp_info", quarter, ".rds"))
hb_details <- read_rds(paste0(publication_path, "hb_info", quarter, ".rds"))

practice_movement <- read_rds(paste0(publication_path, "practice_movement", quarter, ".rds"))
cluster_movement<- read_rds(paste0(publication_path, "cluster_movement", quarter, ".rds"))
hscp_movement <- read_rds(paste0(publication_path, "hscp_movement", quarter, ".rds"))
hb_movement <- read_rds(paste0(publication_path, "hb_movement", quarter, ".rds"))
scotland_movement <- read_rds(paste0(publication_path, "scotland_movement", quarter, ".rds"))

ls_change_practice <- read_rds(paste0(publication_path, "ls_change_practice", quarter, ".rds"))
ls_change_cluster<- read_rds(paste0(publication_path, "ls_change_cluster", quarter, ".rds"))
ls_change_hscp <- read_rds(paste0(publication_path, "ls_change_hscp", quarter, ".rds"))
ls_change_hb <- read_rds(paste0(publication_path, "ls_change_hb", quarter, ".rds"))
ls_change_scotland <- read_rds(paste0(publication_path, "ls_change_scotland", quarter, ".rds"))

top15_practice <- read_rds(paste0(publication_path, "top15_practice", quarter, ".rds"))
top15_cluster<- read_rds(paste0(publication_path, "top15_cluster", quarter, ".rds"))
top15_hscp <- read_rds(paste0(publication_path, "top15_hscp", quarter, ".rds"))
top15_hb <- read_rds(paste0(publication_path, "top15_board", quarter, ".rds"))
top15_scotland <- read_rds(paste0(publication_path, "top15_scotland", quarter, ".rds"))

#### Shape files ####

ShapeFileHB = st_read(dsn=".", layer="SG_NHS_HealthBoards_2019") # opens up the simpleHB layer of the Shapefile
ShapeFileHB <- st_transform(ShapeFileHB, st_crs(4326))

ShapeFileHSCP = st_read(dsn=".", layer="SG_NHS_IntegrationAuthority_2019") # opens up the simpleHB layer of the Shapefile
ShapeFileHSCP <- st_transform(ShapeFileHSCP, st_crs(4326))

ShapeFileHSCP <- ShapeFileHSCP %>%
  rename("HSCPCode" = "HIACode")