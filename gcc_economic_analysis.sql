USE gcc_project;

-- 1. Dataset Overview: Verify total records, countries, and year range
SELECT 
    COUNT(*) AS total_records,
    COUNT(DISTINCT country) AS total_countries,
    MIN(year) AS start_year,
    MAX(year) AS end_year
FROM gcc_data;

-- 2. Latest Economic Snapshot (2024): Rank GCC economies by GDP (in Billions USD)
SELECT 
    country,
    ROUND(gdp / 1000000000, 2) AS gdp_billions_usd,
    ROUND(gdp_growth, 2) AS gdp_growth_pct,
    ROUND(inflation, 2) AS inflation_pct
FROM gcc_data
WHERE year = 2024
ORDER BY gdp DESC;

-- 3. 10-Year Averages (2015–2024): Compare long-term growth and inflation stability
SELECT 
    country,
    ROUND(AVG(gdp) / 1000000000, 2) AS avg_gdp_billions,
    ROUND(AVG(gdp_growth), 2) AS avg_annual_growth_pct,
    ROUND(AVG(inflation), 2) AS avg_inflation_pct
FROM gcc_data
GROUP BY country
ORDER BY avg_annual_growth_pct DESC;

-- 4. Kuwait Deep-Dive: Decade performance & economic cycle classification
SELECT 
    year,
    ROUND(gdp / 1000000000, 2) AS kuwait_gdp_billions,
    ROUND(gdp_growth, 2) AS gdp_growth_pct,
    ROUND(inflation, 2) AS inflation_pct,
    CASE 
        WHEN gdp_growth < 0 THEN 'Contraction'
        WHEN gdp_growth >= 3 THEN 'Strong Expansion'
        ELSE 'Moderate Growth'
    END AS economic_phase
FROM gcc_data
WHERE country = 'Kuwait'
ORDER BY year;

-- 5. COVID-19 Shock & Recovery (2020 vs. 2022): Measure the pandemic dip and oil rebound
SELECT 
    country,
    ROUND(MAX(CASE WHEN year = 2020 THEN gdp_growth END), 2) AS growth_2020_pct,
    ROUND(MAX(CASE WHEN year = 2022 THEN gdp_growth END), 2) AS growth_2022_pct,
    ROUND(MAX(CASE WHEN year = 2022 THEN gdp_growth END) - 
          MAX(CASE WHEN year = 2020 THEN gdp_growth END), 2) AS rebound_swing_pct
FROM gcc_data
WHERE year IN (2020, 2022)
GROUP BY country
ORDER BY rebound_swing_pct DESC;

-- 6. Kuwait vs. GCC Regional Average: Annual growth comparison
SELECT 
    k.year,
    ROUND(k.gdp_growth, 2) AS kuwait_growth_pct,
    ROUND(g.gcc_avg_growth, 2) AS gcc_avg_growth_pct,
    ROUND(k.gdp_growth - g.gcc_avg_growth, 2) AS diff_vs_gcc_pct
FROM gcc_data k
JOIN (
    SELECT year, AVG(gdp_growth) AS gcc_avg_growth
    FROM gcc_data
    GROUP BY year
) g ON k.year = g.year
WHERE k.country = 'Kuwait'
ORDER BY k.year;

-- 7. GCC Share of Total GDP (2024): Calculate each country's economic weight (%)
SELECT 
    country,
    ROUND(gdp / 1000000000, 2) AS gdp_billions_usd,
    ROUND((gdp / SUM(gdp) OVER ()) * 100, 2) AS share_of_gcc_gdp_pct
FROM gcc_data
WHERE year = 2024
ORDER BY share_of_gcc_gdp_pct DESC;

-- 8. Inflation Volatility: Identify countries with the widest price swings (2015–2024)
SELECT 
    country,
    ROUND(MIN(inflation), 2) AS min_inflation_pct,
    ROUND(MAX(inflation), 2) AS max_inflation_pct,
    ROUND(MAX(inflation) - MIN(inflation), 2) AS inflation_spread_pct
FROM gcc_data
GROUP BY country
ORDER BY inflation_spread_pct DESC;

-- 9. Decade Growth Trajectory (2015 vs. 2024): Total GDP expansion over 10 years
SELECT 
    country,
    ROUND(MAX(CASE WHEN year = 2015 THEN gdp END) / 1000000000, 2) AS gdp_2015_billions,
    ROUND(MAX(CASE WHEN year = 2024 THEN gdp END) / 1000000000, 2) AS gdp_2024_billions,
    ROUND(((MAX(CASE WHEN year = 2024 THEN gdp END) - MAX(CASE WHEN year = 2015 THEN gdp END)) / 
            MAX(CASE WHEN year = 2015 THEN gdp END)) * 100, 2) AS total_10yr_growth_pct
FROM gcc_data
WHERE year IN (2015, 2024)
GROUP BY country
ORDER BY total_10yr_growth_pct DESC;
