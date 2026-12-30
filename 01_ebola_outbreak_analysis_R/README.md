# Ebola Outbreak Data Analysis (R)

## Objective
Explore Ebola-related public-health indicator data by country and reporting date, prepare consistent data for analysis, and summarize reported trends.

## Dataset
The project dataset is stored at `data/ebola_data.csv`. The analysis script is `analysis.R`.

## Analysis workflow
1. Inspect and clean the source data.
2. Standardize dates, indicator names, country names, and numeric values.
3. Summarize observations by country and indicator.
4. Examine reporting trends over time.
5. Review the latest available values by indicator and country.

## Running the analysis
Open this project folder as the working directory in R or RStudio, install the packages listed at the top of `analysis.R`, and run the script. It writes summary tables to `outputs/` and a trend chart to `figures/`.

## Interpretation notes
Indicators may represent cumulative totals, daily counts, or other measures. Do not add values across dates or combine different indicators unless their definitions support that operation. Missing reports should not automatically be interpreted as zero.

## Tools
R, tidyverse, lubridate, exploratory data analysis, CSV.
