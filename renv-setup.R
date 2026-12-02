# Run once in this project to create renv.lock for your R version and repository.
if (!requireNamespace("renv", quietly = TRUE)) {
  install.packages("renv")
}

renv::init()
renv::install("knitr")  # needed to execute the Quarto report's R chunk
renv::snapshot()
renv::status()

# On a fresh clone with renv.lock, use: renv::restore()
