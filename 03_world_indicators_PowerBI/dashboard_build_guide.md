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
