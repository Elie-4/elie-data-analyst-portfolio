# New York City Borough Population Analysis (SQL)

## Project objective
Analyze 2017 population figures for New York City's five boroughs using SQL to compare borough sizes and population shares.

## Dataset
The project uses `data/nyc_2017_population.csv`, containing one population record for each of the five boroughs.

## Questions answered
1. What is the combined population of the five boroughs?
2. How do the boroughs rank from largest to smallest?
3. What percentage of the combined population lives in each borough?
4. How does each borough compare with the average borough population?
5. Which borough has the largest population, and which has the smallest?

## Key findings
- Combined population in the dataset: **8,622,698**.
- Brooklyn is the most populated borough: **2,648,771**.
- Staten Island is the least populated borough: **479,458**.
- Population shares are calculated against the combined population and rounded to two decimal places.

## Project files
- `analysis.sql` — complete, rerunnable SQLite script that creates and populates the table, then runs the five analyses.
- `data/nyc_2017_population.csv` — source population data.
- `outputs/borough_population_analysis.csv` — exported borough population-share results.

## How to run
Open the complete `analysis.sql` script in SQLite Online or another SQLite-compatible SQL client and run it. The script drops and recreates the `nyc_population` table, inserts the five borough records, and runs the analysis queries.

## SQL skills demonstrated
Table creation, data insertion, aggregation with `SUM` and `AVG`, window functions with `RANK`, subqueries, common table expressions (CTEs), joins, calculated percentages, sorting, and rounding.

## Scope and interpretation
This analysis covers the five borough-level records in the supplied 2017 dataset. Findings should be interpreted as comparisons within this dataset and year.
