SELECT *
FROM worldlifeexpectancy;

SELECT Country, MIN(`Life expectancy`), MAX(`Life expectancy`)
FROM worldlifeexpectancy
GROUP BY Country
HAVING MIN(`Life expectancy`) <> 0
AND MAX(`Life expectancy`) <> 0
ORDER BY Country DESC;

SELECT Country, 
	MIN(`Life expectancy`), 
    MAX(`Life expectancy`),
    ROUND(MAX(`Life expectancy`) - MIN(`Life expectancy`),1) as 15y_difference
FROM worldlifeexpectancy
GROUP BY Country
HAVING MIN(`Life expectancy`) <> 0
AND MAX(`Life expectancy`) <> 0
ORDER BY 15y_difference DESC;

SELECT Year, ROUND(AVG(`Life expectancy`))
FROM worldlifeexpectancy
WHERE `Life expectancy` <> 0
GROUP BY year
ORDER BY year;

SELECT country, year, `Life expectancy`
FROM worldlifeexpectancy
WHERE  country like 'united states of america' 
;

SELECT country, ROUND(AVG(`Life expectancy`),1) as Life_exp, ROUND(AVG(GDP),1) AS GDP
FROM worldlifeexpectancy
GROUP BY country
HAVING Life_exp <> 0
AND GDP <> 0
ORDER By GDP DESC;

SELECT
SUM(CASE
	WHEN GDP >= 1500 THEN 1
    ELSE 0
END) High_count,
ROUND(AVG(CASE
	WHEN GDP >= 1500 THEN `Life expectancy`
    ELSE NULL
END)) High_GDP_avgLE,
SUM(CASE
	WHEN GDP <= 1500 THEN 1
    ELSE 0
END) Low_count,
ROUND(AVG(CASE
	WHEN GDP <= 1500 THEN `Life expectancy`
    ELSE NULL
END)) Low_GDP_avgLE
FROM worldlifeexpectancy;

SELECT Status, COUNT(DISTINCT Country), Round(AVG(`Life expectancy`), 1)
FROM worldlifeexpectancy
GROUP BY Status;

SELECT country, ROUND(AVG(`Life expectancy`),1) as Life_exp, ROUND(AVG(BMI),1) AS BMI
FROM worldlifeexpectancy
GROUP BY country
HAVING Life_exp <> 0
AND BMI <> 0
ORDER By BMI ASC;

SELECT country, 
	year, 
	`Life expectancy`, 
    `Adult Mortality`, 
    SUM(`Adult Mortality`) OVER(PARTITION BY country ORDER BY Year)
FROM worldlifeexpectancy;

SELECT Country, ROUND(AVG(`Life expectancy`),1), RANK() OVER( ORDER BY ROUND(AVG(`Life expectancy`),1) DESC) as ranking 
FROM worldlifeexpectancy
GROUP BY country;

SELECT country, year, `Life expectancy`, DENSE_RANK() OVER(  ORDER BY `Life expectancy` DESC) as ranking 
FROM worldlifeexpectancy
WHERE country Like 'United states%'
;