--DATA CLEANING--
--1. viweing All Data--
select *
from dbo.child_illiteracy_regional_trends;
--2. Total Number of records--
select count(*) as Total_Records
from
dbo.child_illiteracy_regional_trends;
--3. checking for missing values--
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(region) AS Region,
    COUNT(year) AS Year,
    COUNT(learning_poverty_pct) AS Learning_Poverty,
    COUNT(out_of_school_rate_pct) AS Out_of_School_Rate,
    COUNT(population_under_10_millions) AS Population_Under_10,
    COUNT(est_illiterate_children_millions) AS Estimated_Illiterate_Children
FROM dbo.child_illiteracy_regional_trends;
--4. checking for duplicates--
SELECT
    region,
    year,
    COUNT(*) AS Duplicate_Count
FROM dbo.child_illiteracy_regional_trends
GROUP BY
    region,
    year
HAVING COUNT(*) > 1;
--5. checking for invalid value--
SELECT
    MIN(year) AS First_Year,
    MAX(year) AS Last_Year
FROM dbo.child_illiteracy_regional_trends;
--6. percentage column--
SELECT *
FROM dbo.child_illiteracy_regional_trends
WHERE learning_poverty_pct < 0
   OR learning_poverty_pct > 100
   OR out_of_school_rate_pct < 0
   OR out_of_school_rate_pct > 100
   OR foundational_reading_proficiency_pct < 0
   OR foundational_numeracy_proficiency_pct < 0;
   --7. negative value--
   SELECT *
FROM dbo.child_illiteracy_regional_trends
WHERE population_under_10_millions < 0
   OR est_illiterate_children_millions < 0
   OR avg_years_of_schooling < 0;
   --8. checking for inconsistency--
   SELECT DISTINCT region
FROM dbo.child_illiteracy_regional_trends
ORDER BY region;
--8. review data type--
EXEC sp_help 'dbo.child_illiteracy_regional_trends';

--EXPLORATORY DATA ANALYSIS

--1. Total rows
SELECT COUNT(DISTINCT region) AS Total_Regions
FROM dbo.child_illiteracy_regional_trends;
--2. Year Range--
SELECT
    MIN(year) AS First_Year,
    MAX(year) AS Last_Year
FROM dbo.child_illiteracy_regional_trends;
--3. Average Learning Poverty--
SELECT
    AVG(learning_poverty_pct) AS Avg_Learning_Poverty
FROM dbo.child_illiteracy_regional_trends;
--4. Average Out-of-School Rate--
SELECT
    AVG(out_of_school_rate_pct) AS Avg_Out_of_School_Rate
FROM dbo.child_illiteracy_regional_trends;

--Key Business Questions--
--1. Which region has the highest average learning poverty?
SELECT
    region,
    AVG(learning_poverty_pct) AS Avg_Learning_Poverty
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Learning_Poverty DESC;
--2. Which region has the highest average out-of-school rate?
SELECT
    region,
    AVG(out_of_school_rate_pct) AS Avg_Out_of_School_Rate
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Out_of_School_Rate DESC;
--3. Which region has the most illiterate children?
SELECT
    region,
    AVG(est_illiterate_children_millions) AS Avg_Illiterate_Children
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Illiterate_Children DESC;
--4. How has learning poverty changed over time?
SELECT
    year,
    AVG(learning_poverty_pct) AS Avg_Learning_Poverty
FROM dbo.child_illiteracy_regional_trends
GROUP BY year
ORDER BY year;
--5. How has the out-of-school rate changed over time?
SELECT
    year,
    AVG(out_of_school_rate_pct) AS Avg_Out_of_School_Rate
FROM dbo.child_illiteracy_regional_trends
GROUP BY year
ORDER BY year;
--6. Which regions have the highest foundational reading proficiency?
SELECT
    region,
    AVG(foundational_reading_proficiency_pct) AS Avg_Reading
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Reading DESC;
--7. Which regions have the highest foundational numeracy proficiency
SELECT
    region,
    AVG(foundational_numeracy_proficiency_pct) AS Avg_Numeracy
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Numeracy DESC;
--8. Which regions have the highest average years of schooling?
SELECT
    region,
    AVG(avg_years_of_schooling) AS Avg_Schooling
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Schooling DESC;
-- Rounding results to 2dp

SELECT
    region,
    ROUND(AVG(learning_poverty_pct),2) AS Learning_Poverty,
    ROUND(AVG(out_of_school_rate_pct),2) AS Out_of_School_Rate,
    ROUND(AVG(foundational_reading_proficiency_pct),2) AS Reading,
    ROUND(AVG(foundational_numeracy_proficiency_pct),2) AS Numeracy,
    ROUND(AVG(avg_years_of_schooling),2) AS Avg_Schooling
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Learning_Poverty DESC;
SELECT
    region,
    ROUND(AVG(learning_poverty_pct), 2) AS Avg_Learning_Poverty
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Learning_Poverty DESC;
SELECT
    region,
    ROUND(AVG(out_of_school_rate_pct), 2) AS Avg_Out_of_School_Rate
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Out_of_School_Rate DESC;
SELECT
    region,
    ROUND(AVG(est_illiterate_children_millions), 2) AS Avg_Illiterate_Children
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Illiterate_Children DESC;
SELECT
    year,
    ROUND(AVG(learning_poverty_pct), 2) AS Avg_Learning_Poverty
FROM dbo.child_illiteracy_regional_trends
GROUP BY year
ORDER BY year;
SELECT
    year,
    ROUND(AVG(out_of_school_rate_pct), 2) AS Avg_Out_of_School_Rate
FROM dbo.child_illiteracy_regional_trends
GROUP BY year
ORDER BY year;
SELECT
    region,
    ROUND(AVG(foundational_reading_proficiency_pct), 2) AS Avg_Reading
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Reading DESC;
SELECT
    region,
    ROUND(AVG(foundational_numeracy_proficiency_pct), 2) AS Avg_Numeracy
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Numeracy DESC;
SELECT
    region,
    ROUND(AVG(avg_years_of_schooling), 2) AS Avg_Years_of_Schooling
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Years_of_Schooling DESC;
SELECT
    region,
    ROUND(AVG(learning_poverty_pct), 2) AS Learning_Poverty,
    ROUND(AVG(out_of_school_rate_pct), 2) AS Out_of_School_Rate,
    ROUND(AVG(foundational_reading_proficiency_pct), 2) AS Reading_Proficiency,
    ROUND(AVG(foundational_numeracy_proficiency_pct), 2) AS Numeracy_Proficiency,
    ROUND(AVG(avg_years_of_schooling), 2) AS Avg_Years_of_Schooling,
    ROUND(AVG(est_illiterate_children_millions), 2) AS Illiterate_Children_Millions
FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Learning_Poverty DESC;

--Advanced Analysis--
--1. Ranking Regions by Learning Poverty
SELECT
    region,
    ROUND(AVG(learning_poverty_pct),2) AS Avg_Learning_Poverty,
    RANK() OVER(
        ORDER BY AVG(learning_poverty_pct) DESC
    ) AS Learning_Poverty_Rank
FROM dbo.child_illiteracy_regional_trends
GROUP BY region;
--2. Ranking Regions by Out-of-School Rate
SELECT
    region,
    ROUND(AVG(out_of_school_rate_pct),2) AS Avg_Out_of_School_Rate,
    RANK() OVER(
        ORDER BY AVG(out_of_school_rate_pct) DESC
    ) AS Out_of_School_Rank
FROM dbo.child_illiteracy_regional_trends
GROUP BY region;
--3. Categorizing Learning Poverty Using CASE
SELECT
    region,
    ROUND(AVG(learning_poverty_pct),2) AS Avg_Learning_Poverty,

    CASE
        WHEN AVG(learning_poverty_pct) >= 70 THEN 'Very High'
        WHEN AVG(learning_poverty_pct) >= 50 THEN 'High'
        WHEN AVG(learning_poverty_pct) >= 30 THEN 'Moderate'
        ELSE 'Low'
    END AS Poverty_Level

FROM dbo.child_illiteracy_regional_trends
GROUP BY region
ORDER BY Avg_Learning_Poverty DESC;
--4. Categorizing Out-of-School Rate
SELECT
    region,
    ROUND(AVG(out_of_school_rate_pct),2) AS Avg_Out_of_School,

    CASE
        WHEN AVG(out_of_school_rate_pct) >= 30 THEN 'Critical'
        WHEN AVG(out_of_school_rate_pct) >= 20 THEN 'High'
        WHEN AVG(out_of_school_rate_pct) >= 10 THEN 'Moderate'
        ELSE 'Low'
    END AS Risk_Level

FROM dbo.child_illiteracy_regional_trends
GROUP BY region;
--5. Creating a View for Power BI
go
CREATE VIEW vw_Education_Analysis AS

SELECT
    region,
    year,
    learning_poverty_pct,
    out_of_school_rate_pct,
    foundational_reading_proficiency_pct,
    foundational_numeracy_proficiency_pct,
    avg_years_of_schooling,
    est_illiterate_children_millions
FROM dbo.child_illiteracy_regional_trends;
