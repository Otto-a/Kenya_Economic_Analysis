-- KENYA ECONOMIC ANALYSIS
-- Data source: World Bank
-- Period: 1960–2025

USE kenya_economic_analysis;

-- Analysis question: What does the dataset contain and what period does it cover?
SELECT 
    *
FROM
    economic_indicators
ORDER BY year;

-- Analysis question: How have Kenya's economic indicators changed over the last decade?
SELECT 
    year,
    fdi,
    gdp_growth,
    gdp_per_capita,
    inflation,
    unemployment
FROM
    economic_indicators
WHERE
    year BETWEEN 2015 AND 2025
ORDER BY year;

-- Analysis question: What was Kenya's average annual GDP growth over the available period?

SELECT 
    ROUND(AVG(gdp_growth), 2) AS average_gdp_growth
FROM
    economic_indicators;

-- Analysis question: What were Kenya's strongest and weakest GDP growth observations?
SELECT 
    MAX(gdp_growth) AS strongest_gdp_growth,
    MIN(gdp_growth) AS weakest_gdp_growth
FROM
    economic_indicators;

-- Analysis question: Which years did Kenya experience negative GDP growth?
SELECT 
    year, gdp_growth
FROM
    economic_indicators
WHERE
    gdp_growth < 0
ORDER BY gdp_growth ASC;

-- 6: What was Kenya's average inflation over the available period?
SELECT 
    ROUND(AVG(inflation), 2) AS average_inflation
FROM
    economic_indicators;

-- 7: Which year recorded the highest inflation?
SELECT 
    year, inflation
FROM
    economic_indicators
ORDER BY inflation DESC
LIMIT 1;

-- 8: What was Kenya's average unemployment rate over the available period?
SELECT 
    ROUND(AVG(unemployment), 2) AS average_unemployment
FROM
    economic_indicators;
    
-- 9: Which year recorded the highest FDI net inflows as a percentage of GDP?
SELECT 
    year, fdi
FROM
    economic_indicators
ORDER BY fdi DESC
LIMIT 1;

-- 10: Find years when inflation exceeded 10%

SELECT 
    year, inflation, gdp_growth
FROM
    economic_indicators
WHERE
    inflation > 10
ORDER BY inflation DESC;


-- 11: Average GDP growth and inflation by decade
SELECT 
    FLOOR(year / 10) * 10 AS decade,
    ROUND(AVG(gdp_growth), 2) AS average_gdp_growth,
    ROUND(AVG(inflation), 2) AS avg_inflation
FROM
    economic_indicators
GROUP BY FLOOR(year / 10) * 10
ORDER BY decade;

-- 12: GDP growth classification

SELECT 
    year,
    gdp_growth,
    CASE
        WHEN gdp_growth IS NULL THEN 'No data'
        WHEN gdp_growth < 0 THEN 'Economic contraction'
        WHEN gdp_growth < 3 THEN 'Slow growth'
        WHEN gdp_growth < 6 THEN 'Moderate growth'
        ELSE 'High growth'
    END AS growth_category
FROM
    economic_indicators
ORDER BY year;

-- 13: Count the years in each GDP growth category
SELECT 
    CASE
        WHEN gdp_growth IS NULL THEN 'No data'
        WHEN gdp_growth < 0 THEN 'Economic contraction'
        WHEN gdp_growth < 3 THEN 'Slow growth'
        WHEN gdp_growth < 6 THEN 'Moderate growth'
        ELSE 'High growth'
    END AS growth_category,
    COUNT(*) AS number_of_years
FROM
    economic_indicators
GROUP BY growth_category
ORDER BY number_of_years DESC;

-- 14: Compare average economic performance across periods

WITH period_data AS (
	SELECT 
    CASE
        WHEN year BETWEEN 1960 AND 1979 THEN '1960-1979'
        WHEN year BETWEEN 1980 AND 1999 THEN '1980-1999'
        WHEN year BETWEEN 2000 AND 2019 THEN '2000-2019'
        ELSE '2020-2025'
    END AS period,
    gdp_growth,
    inflation,
    unemployment
FROM
    economic_indicators
)
SELECT 
    period,
    ROUND(AVG(gdp_growth), 2) AS average_gdp_growth,
    ROUND(AVG(inflation), 2) AS average_inflation,
    ROUND(AVG(unemployment), 2) AS average_unemployment
FROM period_data
GROUP BY period
ORDER BY period;

-- 15: Compare GDP growth with the previous year

SELECT
    year,
    gdp_growth,
    LAG(gdp_growth) OVER (ORDER BY year) AS previous_year_growth,
    ROUND(
        gdp_growth - LAG(gdp_growth) OVER (ORDER BY year),
        2
    ) AS growth_change
FROM economic_indicators
ORDER BY year;

-- 16: Rank years by GDP growth

SELECT
    year,
    gdp_growth,
    RANK() OVER (
        ORDER BY gdp_growth DESC
    ) AS growth_rank
FROM economic_indicators
WHERE gdp_growth IS NOT NULL
ORDER BY growth_rank;

-- 17: Rank years by inflation

SELECT
    year,
    inflation,
    RANK() OVER (
        ORDER BY inflation DESC
    ) AS inflation_rank
FROM economic_indicators
WHERE inflation IS NOT NULL
ORDER BY inflation_rank
LIMIT 10;

-- 18: Calculate the three-year moving average of GDP growth
SELECT 
	year,
    gdp_growth,
	ROUND(AVG(gdp_growth) OVER (order by year ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) as three_year_moving_average
    FROM economic_indicators
    ORDER BY year;
    

-- 19: Compare GDP per capita with the previous year

SELECT 
    year,
    gdp_per_capita,
    LAG(gdp_per_capita) OVER (ORDER BY year) AS previous_year_gdp_per_capita,
    ROUND(gdp_per_capita - LAG(gdp_per_capita) OVER (ORDER BY year), 2) as change_from_previous_year
FROM
    economic_indicators
ORDER BY year;

-- 20: Identify years with high inflation and low GDP growth
SELECT 
    year, inflation, gdp_growth
FROM
    economic_indicators
WHERE
    inflation > 10 AND gdp_growth < 3
ORDER BY inflation DESC;

	
        
    
    

