# Input data are distributed with R; this avoids a network dependency.
source("config.R")
dir.create(config$processed_dir, recursive = TRUE, showWarnings = FALSE)

air_quality <- datasets::airquality
if (config$complete_cases_only) {
  air_quality <- stats::na.omit(air_quality)
}

utils::write.csv(
  air_quality,
  file = file.path(config$processed_dir, "airquality_clean.csv"),
  row.names = FALSE
)
message("Wrote cleaned records: ", nrow(air_quality))
