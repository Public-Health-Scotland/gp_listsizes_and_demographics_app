##########################################################
# server_1_quarterly_snapshot.R
# Output Review Dashboard
# Original author(s): Ryan Conway
# Original date: 2025-08

# Calls in modular server scripts for creating plots in the quarterly
# snapshot tab
##########################################################

source(file.path("server/server_1aa_quarterly_snapshot_registered_patients.R"),
       local = TRUE)$value

source(file.path("server/server_1ab_quarterly_snapshot_SIMD.R"),
       local = TRUE)$value

source(file.path("server/server_1ac_quarterly_snapshot_UR.R"),
       local = TRUE)$value
