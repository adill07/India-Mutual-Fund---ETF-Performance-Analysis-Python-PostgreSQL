-- Show top 20 rows of the dataset
SELECT * FROM mf_data
LIMIT 20;


-- Which are the top10 schemes that have the highest NAV values?
SELECT scheme_name, nav_value
FROM mf_data
ORDER BY nav_value DESC
LIMIT 10;


-- Which AMCs have the highest total AUM?
SELECT amc_name, SUM(average_aum_cr) AS total_aum
FROM mf_data
GROUP BY amc_name
ORDER BY total_aum DESC
LIMIT 1;


-- What is the average NAV for each AMC?
SELECT amc_name, ROUND(AVG(nav_value), 2) AS avg_nav
FROM mf_data
GROUP BY amc_name
ORDER BY avg_nav DESC;


-- Which scheme categories have the highest average NAV?
SELECT scheme_category, ROUND(AVG(nav_value), 2) as avg_nav
FROM mf_data
GROUP BY scheme_category
ORDER BY avg_nav DESC
LIMIT 1;


-- Which scheme categories manage the highest AUM?
SELECT scheme_category, SUM(average_aum_cr) AS avg_aum
FROM mf_data
GROUP BY scheme_category
ORDER BY avg_aum DESC
LIMIT 1;


-- What are the top 10 schemes by AUM?
SELECT scheme_name, SUM(average_aum_cr) AS aum
FROM mf_data
GROUP BY scheme_name
ORDER BY aum DESC
LIMIT 10;


-- What is the relationship between launch year and average NAV?
SELECT launch_year, ROUND(AVG(nav_value), 2) AS avg_nav
FROM mf_data
GROUP BY launch_year
ORDER BY launch_year;


-- How many schemes were launched each year?
SELECT launch_year, COUNT(scheme_code) as num_of_schemes
FROM mf_data
GROUP BY launch_year
ORDER by launch_year;


-- What is the average NAV of active vs closed schemes?
SELECT is_active, ROUND(AVG(nav_value), 2) AS avg_nav
FROM mf_data
GROUP BY is_active
ORDER BY avg_nav DESC;


-- How many schemes are active right now?
SELECT is_active, COUNT(scheme_code) AS active_schemes
FROM mf_data
GROUP BY is_active;


-- Which AMCs have the highest number of active schemes?
SELECT amc_name, COUNT(*) AS active_schemes
FROM mf_data
WHERE is_active = 'Yes'
GROUP BY amc_name
ORDER BY active_schemes DESC
LIMIT 1;


-- What are the Top10 AMCs by average AUM per scheme
SELECT scheme_name, amc_name, ROUND(AVG(average_aum_cr), 2) AS avg_aum
FROM mf_data
GROUP BY scheme_name, amc_name
ORDER BY avg_aum DESC
LIMIT 10;


-- Scheme performance by minimum investment amount
SELECT scheme_name, MIN(scheme_min_amt) AS min_inv_amt
FROM mf_data
WHERE scheme_min_amt > 0
GROUP BY scheme_name
ORDER BY min_inv_amt;


-- Which schemes have the highest NAV growth (latest NAV vs average AUM)?
SELECT scheme_name, amc_name, nav_value AS latest_nav, average_aum_cr, 
	ROUND(nav_value / NULLIF(average_aum_cr, 0), 2) AS nav_growth_score
FROM mf_data
WHERE average_aum_cr > 0
ORDER BY nav_growth_score DESC
LIMIT 10;


-- Category-wise median NAV values
SELECT scheme_category,
PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY nav_value) AS median_nav
FROM mf_data
GROUP BY scheme_category;


-- Which schemes performed best in each AMC?
SELECT amc_name, scheme_name, nav_value
FROM mf_data
WHERE (amc_name, nav_value) IN (
    SELECT amc_name, MAX(nav_value)
    FROM mf_data
    GROUP BY amc_name);
	


-- What are the top 5 AMCs with highest average NAV and  also show their scheme count?
SELECT amc_name, ROUND(AVG(nav_value), 2) as avg_nav, COUNT(*) as total_schemes, SUM(average_aum_cr) as total_aum
FROM mf_data
GROUP BY amc_name
ORDER BY avg_nav DESC
LIMIT 5;



-- What is the performance of each scheme category, and what is the ratio of active vs closed schemes within each category?
SELECT 
    scheme_category,
    AVG(nav_value) AS avg_nav,
    SUM(average_aum_cr) AS total_aum,
    COUNT(*) AS total_schemes,
    SUM(CASE WHEN is_active = 'Yes' THEN 1 ELSE 0 END) AS active_schemes,
    ROUND(SUM(CASE WHEN is_active = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS active_percentage
FROM mf_data
GROUP BY scheme_category
ORDER BY total_aum DESC;



-- What is the performance comparison across scheme age groups?
SELECT 
    CASE 
        WHEN (2025 - launch_year) < 5 THEN 'New (0-5 yrs)'
        WHEN (2025 - launch_year) BETWEEN 5 AND 10 THEN 'Mid (5-10 yrs)'
        ELSE 'Old (>10 yrs)'
    END AS scheme_age_group,
    ROUND(AVG(nav_value), 2) AS avg_nav,
    ROUND(AVG(average_aum_cr), 2) AS avg_aum_cr,
    COUNT(*) AS scheme_count
FROM mf_data
WHERE launch_year IS NOT NULL
GROUP BY scheme_age_group
ORDER BY avg_nav DESC;



-- Which AMCs perform consistently across all their mutual fund schemes?
SELECT amc_name,
       COUNT(*) AS total_schemes,
       MIN(nav_value) AS min_nav,
       MAX(nav_value) AS max_nav,
       ROUND(AVG(nav_value), 2) AS avg_nav,
       ROUND(STDDEV(nav_value), 2) AS nav_std_dev,
       ROUND(AVG(average_aum_cr), 2) AS avg_aum_cr
FROM mf_data
GROUP BY amc_name
HAVING COUNT(*) >= 5 AND STDDEV(nav_value) < 50  -- Consistent performers
ORDER BY avg_nav DESC;


-- How do mutual fund schemes perform across different NAV tiers, and how do their AUM, minimum investment, and active status vary by tier?
SELECT    
	CASE 
        WHEN nav_value > 200 THEN 'Premium (>200)'
        WHEN nav_value BETWEEN 100 AND 200 THEN 'High (100-200)'
        WHEN nav_value BETWEEN 50 AND 99 THEN 'Medium (50-99)'
        ELSE 'Low (<50)'
    END AS nav_tier,
    COUNT(*) AS scheme_count,
    ROUND(AVG(average_aum_cr), 2) AS avg_aum_cr,
    ROUND(AVG(scheme_min_amt), 2) AS avg_min_investment,
    ROUND(SUM(CASE WHEN is_active = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS active_percentage
FROM mf_data
WHERE nav_value IS NOT NULL
GROUP BY nav_tier
ORDER BY avg_aum_cr DESC;


-- Which mutual fund schemes have high NAV but relatively low AUM, indicating potential investment opportunities?
SELECT scheme_name, amc_name, scheme_category, nav_value, average_aum_cr,
       ROUND(nav_value / average_aum_cr, 2) as nav_to_aum_ratio
FROM mf_data
WHERE average_aum_cr > 0 AND nav_value > 100
ORDER BY nav_to_aum_ratio DESC
LIMIT 10;


-- Scheme age analysis with performance brackets
SELECT 
    CASE 
        WHEN (2025 - launch_year) < 5 THEN 'New (0-5 yrs)'
        WHEN (2025 - launch_year) BETWEEN 5 AND 10 THEN 'Mid (5-10 yrs)'
        ELSE 'Old (>10 yrs)'
    END as scheme_age_group,
    ROUND(AVG(nav_value), 2) AS avg_nav,
    ROUND(AVG(average_aum_cr), 2) AS avg_aum_cr,
    COUNT(*) AS scheme_count
FROM mf_data
WHERE launch_year IS NOT NULL
GROUP BY scheme_age_group
ORDER BY avg_nav DESC;