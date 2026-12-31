# World Indicators Dashboard (Power BI)

## Objective
Explore population, economic, health, and technology indicators across countries and regions using a three-page Power BI report.

## Dashboard pages
1. **Global Population Analysis** — country population comparisons, the ten most populated countries, and population by region.
2. **Economic Analysis** — GDP by region, the ten countries with the highest GDP, and health expenditure as a percentage of GDP. 
3. **Internet Usage Analysis** — internet usage comparisons by country and by region.

## Project files
- `World_Economic_Indicators_Dashboard.pbix` — finished Power BI report.
- `data/world_indicators_source.csv` — source dataset.
- `data/world_indicators_clean.csv` — prepared dataset.
- `outputs/data_profile.csv` — dataset profile.
- `data_dictionary.md` — descriptions of the dataset's fields.
- `measures.dax` — example DAX measures.
- `power_query_m.m` — Power Query M preparation example.
- `dashboard_build_guide.md` — report design and validation notes.

## Tools
Power BI Desktop, Power Query, DAX, CSV.

## Notes
The report file is included in this repository. Confirm units and definitions in the source data before interpreting or comparing indicators. Ratio fields such as internet usage and health expenditure percentages should not be summed.
## Dashboard Screenshots

### 1. Global Population Analysis
![Population Analysis](outputs/population_analysis.png)

### 2. GDP Analysis
![GDP Analysis](outputs/gdp_analysis.png)

### 3. Internet Usage Analysis
![Internet Usage Analysis](outputs/internet_usage_analysis.png)
