install.packages(c(
  "tidyverse",    # core wrangling + ggplot2
  "data.table",   # fast operations on large WVS files
  "here",         # robust file paths
  "WDI",          # World Bank API
  "countrycode",  # harmonise ISO codes across datasets
  "naniar",       # missing data visualisation
  "janitor",      # clean_names(), tabyl()
  "skimr",        # quick data summaries
  "readxl"        # in case any source files are .xlsx
))
install.packages("WDI")
renv::snapshot()

library(WDI)

gini_raw <- WDI(
  country = "all",
  indicator = "SI.POV.GINI",
  start = 1980,
  end = 2023,
  extra = TRUE
)

saveRDS(gini_raw, "data/raw/worldbank/gini_worldbank.rds")



