# Power BI dashboard build guide

## Data model
Load `data/world_indicators_clean.csv` and name the table `WorldIndicators`.
The dataset is a country-year indicator table. Confirm the grain and whether any country-year rows are duplicated before treating measures as additive.

## Recommended report pages

### Page 1 — Global overview
- KPI cards: Total GDP, Total Population, Country Count, Average Internet Usage.
- Filled map: Country, colored by GDP per Capita (if geographic mapping resolves country names correctly).
- Bar chart: GDP by Region.
- Slicers: Year, Region, Country.

### Page 2 — Health and demographics
- Clustered columns: Average Life Expectancy (Female) vs (Male) by Region.
- Scatter: Birth Rate vs Infant Mortality Rate; size by Population Total; legend by Region.
- KPI: Female-Male Life Expectancy Gap.
- Slicers: Year and Region.

### Page 3 — Economy and environment
- Scatter: GDP vs CO2 Emissions, country in details, region in legend.
- Bar chart: GDP per Capita by Country (Top N filter).
- Matrix: Region and Country with GDP, Internet Usage, and Health Expenditure % GDP.
- Slicers: Year and Region.

## Measures
Copy measures from `measures.dax` into Power BI's Modeling > New measure.

## Validation checklist
- Check whether Year is a whole number and Country/Region are text.
- Confirm missing-value rates for each KPI before interpreting averages.
- Do not sum ratio fields such as Birth Rate, Internet Usage, or Health Expenditure % GDP; use averages or carefully defined weighted measures.
- Check the source's units for GDP, CO2, and percentage/rate fields.
- Avoid summing country population across multiple years in a visual unless the year filter restricts the result to one year.

## Deliverable note
A `.pbix` report must be authored and saved in Power BI Desktop. This repository supplies the cleaned data, Power Query M, DAX measures, and a detailed report specification; it does not contain a fabricated `.pbix` file.

# Power BI Dashboard Build Guide

## Project overview

This project uses Power BI Desktop to analyze world population, economic performance, and internet usage across countries and regions.

The report contains three completed pages and uses data from 2012.

## Data model

- Source file: `data/world_indicators_clean.csv`
- Main table: `WorldIndicators`
- Data preparation: Power Query
- Calculations: DAX

## Dashboard pages

### Page 1 — Global Population Analysis

Visuals include:
- World population by country.
- Top 10 most populated countries.
- Total population by region.

### Page 2 — GDP Analysis

Visuals include:
- Top 10 countries by GDP.
- GDP by world region.
- Health expenditure as a percentage of GDP.

### Page 3 — Internet Usage Analysis

Visuals include:
- Internet usage by country.
- Internet usage by region.

## Data preparation

The dataset was imported and prepared using Power Query. Data types and fields were checked to support analysis and visualization.

## Analysis considerations

- Population and GDP are numerical measures.
- Internet usage and health expenditure percentages are ratio indicators and should not be summed.
- Regional comparisons should use appropriate aggregation.
- The report focuses on the selected year, 2012.
- Missing values and differences in indicator definitions should be considered when interpreting results.

## Project files

- `World_Economic_Indicators_Dashboard.pbix` — completed Power BI report.
- `data/world_indicators_source.csv` — source dataset.
- `data/world_indicators_clean.csv` — cleaned dataset.
- `outputs/data_profile.csv` — dataset profile.
- `outputs/` — dashboard screenshots.
- `data_dictionary.md` — dataset field descriptions.
- `measures.dax` — example DAX measures.
- `power_query_m.m` — Power Query preparation example.

## Tools and skills demonstrated

Power BI Desktop, Power Query, DAX, data cleaning, data modeling, data visualization, and dashboard development.
