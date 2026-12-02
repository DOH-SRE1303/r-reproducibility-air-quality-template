source("config.R")
dir.create(config$results_dir, recursive = TRUE, showWarnings = FALSE)

air_quality <- utils::read.csv(
  file.path(config$processed_dir, "airquality_clean.csv")
)
monthly <- stats::aggregate(
  cbind(Ozone, Temp) ~ Month,
  data = air_quality,
  FUN = mean
)

utils::write.csv(
  monthly,
  file = file.path(config$results_dir, "monthly_summary.csv"),
  row.names = FALSE
)
message("Wrote monthly summary: ", nrow(monthly), " months")
