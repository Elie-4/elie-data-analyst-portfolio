-- NYC Borough Population Analysis (SQLite-compatible)
-- Run this complete script in SQLite Online or another SQLite client.

DROP TABLE IF EXISTS nyc_population;

CREATE TABLE nyc_population (
    borough TEXT PRIMARY KEY,
    population_2017 INTEGER NOT NULL CHECK (population_2017 >= 0)
);

INSERT INTO nyc_population (borough, population_2017) VALUES
    ('Brooklyn', 2648771),
    ('Queens', 2358582),
    ('Manhattan', 1664727),
    ('The Bronx', 1471160),
    ('Staten Island', 479458);

-- 1. Total population
SELECT SUM(population_2017) AS total_population
FROM nyc_population;

-- 2. Borough population ranking
SELECT borough, population_2017,
       RANK() OVER (ORDER BY population_2017 DESC) AS population_rank
FROM nyc_population
ORDER BY population_rank;

-- 3. Share of total population
SELECT borough, population_2017,
       ROUND(
           100.0 * population_2017 /
           (SELECT SUM(population_2017) FROM nyc_population), 2
       ) AS population_share_pct
FROM nyc_population
ORDER BY population_share_pct DESC;

-- 4. Difference from average borough population
WITH borough_stats AS (
    SELECT AVG(population_2017) AS avg_population
    FROM nyc_population
)
SELECT n.borough, n.population_2017,
       ROUND(n.population_2017 - s.avg_population, 0)
           AS difference_from_average
FROM nyc_population AS n
CROSS JOIN borough_stats AS s
ORDER BY n.population_2017 DESC;

-- 5. Largest and smallest boroughs
SELECT
    (SELECT borough FROM nyc_population
     ORDER BY population_2017 DESC LIMIT 1) AS largest_borough,
    (SELECT MAX(population_2017) FROM nyc_population) AS largest_population,
    (SELECT borough FROM nyc_population
     ORDER BY population_2017 ASC LIMIT 1) AS smallest_borough,
    (SELECT MIN(population_2017) FROM nyc_population) AS smallest_population;
