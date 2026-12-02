# Run this file from the project root: source("main.R")
source("config.R")

source("R/01_prepare_data.R")
source("R/02_summarize.R")

quarto <- Sys.which("quarto")
if (!nzchar(quarto)) {
  stop("Quarto CLI was not found. Install Quarto and add it to PATH.")
}
status <- system2(quarto, c("render", "reports/summary.qmd"))
if (!identical(status, 0L)) {
  stop("Quarto report rendering failed.")
}
message("Workflow complete. See results/ and reports/summary.html")
