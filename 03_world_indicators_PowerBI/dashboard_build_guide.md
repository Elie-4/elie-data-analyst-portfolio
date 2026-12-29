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
