-- NYC Borough Population Analysis (SQLite-compatible)
-- Run after creating/loading the nyc_population table from data/nyc_2017_population.csv.

DROP TABLE IF EXISTS nyc_population;
CREATE TABLE nyc_population (
    borough TEXT PRIMARY KEY,
    population_2017 INTEGER NOT NULL CHECK (population_2017 >= 0)
);

-- Import data/nyc_2017_population.csv using your SQL client.
-- Expected boroughs: Brooklyn, Queens, Manhattan, The Bronx, Staten Island.

SELECT SUM(population_2017) AS total_population
FROM nyc_population;

SELECT borough, population_2017,
       RANK() OVER (ORDER BY population_2017 DESC) AS population_rank
FROM nyc_population
ORDER BY population_rank;

SELECT borough, population_2017,
       ROUND(100.0 * population_2017 /
             (SELECT SUM(population_2017) FROM nyc_population), 2) AS population_share_pct
FROM nyc_population
ORDER BY population_share_pct DESC;

WITH borough_stats AS (
    SELECT AVG(population_2017) AS avg_population
    FROM nyc_population
)
SELECT n.borough, n.population_2017,
       ROUND(n.population_2017 - s.avg_population, 0) AS difference_from_average
FROM nyc_population n
CROSS JOIN borough_stats s
ORDER BY n.population_2017 DESC;

SELECT
  (SELECT borough FROM nyc_population ORDER BY population_2017 DESC LIMIT 1) AS largest_borough,
  (SELECT MAX(population_2017) FROM nyc_population) AS largest_population,
  (SELECT borough FROM nyc_population ORDER BY population_2017 ASC LIMIT 1) AS smallest_borough,
  (SELECT MIN(population_2017) FROM nyc_population) AS smallest_population;
