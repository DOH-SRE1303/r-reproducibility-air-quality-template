# air-quality-demo

A small, reusable starter project for R analyses. It demonstrates a documented workflow with a clear entry point, project-relative paths, dependency tracking, and a Quarto report.

This example uses `datasets::airquality`, which ships with R. It does not require external or restricted data, credentials, or a network connection to obtain its input.

## Prepare the public template

The template files are ready to copy into the root of a new GitHub repository. Before marking that repository as a template, open `air-quality-demo.Rproj`, run `source("renv-setup.R")`, and commit the generated `renv.lock`. Record the R version and the package repository or snapshot used; those depend on the environment used to prepare the template.

## Use the template

1. Create a repository from the template or clone it.
2. Open `air-quality-demo.Rproj` in RStudio or another R IDE.
3. Run `renv::restore()` to install the recorded project packages.
4. Run `source("main.R")` from the project root.

The workflow writes a cleaned dataset to `data/processed/`, a monthly summary to `results/`, and a self-contained HTML report to `reports/summary.html`.

## Project layout

- `main.R` runs the workflow in order.
- `config.R` contains shared, non-sensitive project settings.
- `R/` contains the ordered preparation and summary scripts.
- `reports/summary.qmd` creates the HTML report.
- `renv-setup.R` initializes and records the R package environment.

## Data access and credentials

Keep restricted or large data outside Git. Document the approved resource path and access steps, and confirm with privacy or security staff how those details should be described and shared.

This example needs no credentials. If a local workflow later needs credentials, use the `keyring` package with the operating system credential store. Cloud automation should use the platform's approved secret store. Do not put sensitive values in project files.

## Starting a new project

Create a repository from this template, rename the `.Rproj` file and update the README, then change the input and analysis scripts to fit the new work. Keep the project root and run instructions easy to find; add folders only when the project needs them.
