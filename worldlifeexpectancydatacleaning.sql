SELECT *
FROM worldlifeexpectancy;

SELECT count(concat(country,' ', year)),concat(country,' ', year)
FROM worldlifeexpectancy
group by country, year
Having count(concat(country,' ', year)) > 1;


SELECT ROW_ID
FROM (SELECT ROW_ID,
	CONCAT(country, ' ', year),
	ROW_NUMBER() OVER( PARTITION BY CONCAT(country, ' ', year) ORDER BY CONCAT(country, ' ', year)) as rownum
	FROM worldlifeexpectancy) AS rownum_subq
WHERE rownum > 1;

DELETE FROM worldlifeexpectancy
WHERE Row_ID IN (SELECT ROW_ID
FROM (SELECT ROW_ID,
	CONCAT(country, ' ', year),
	ROW_NUMBER() OVER( PARTITION BY CONCAT(country, ' ', year) ORDER BY CONCAT(country, ' ', year)) as rownum
	FROM worldlifeexpectancy) AS rownum_subq
WHERE rownum > 1);

SELECT *
FROM worldlifeexpectancy;

SELECT *
FROM worldlifeexpectancy
WHERE Status = '';

SELECT DISTINCT(Country)
FROM worldlifeexpectancy
WHERE Status = 'Developing';

UPDATE worldlifeexpectancy t1
JOIN worldlifeexpectancy t2 
	ON t1.country = t2.country
SET t1.Status = 'Developing'
WHERE t1.Status = '' 
AND t2.Status <> ''
AND t2.Status = 'Developing';

UPDATE worldlifeexpectancy t1
JOIN worldlifeexpectancy t2 
	ON t1.country = t2.country
SET t1.Status = 'Developed'
WHERE t1.Status = '' 
AND t2.Status <> ''
AND t2.Status = 'Developed';

SELECT *
FROM worldlifeexpectancy t1
JOIN worldlifeexpectancy t2 
	ON t1.country = t2.country;

SELECT *
FROM worldlifeexpectancy
WHERE `Life expectancy` = '';

SELECT t1.country, t1.year, t1.`Life expectancy`,
	-- t2.country, t2.year, t2.`Life expectancy`,
    -- t3.country, t3.year, t3.`Life expectancy`,
    ROUND((t2.`Life expectancy` + t3.`Life expectancy`)/2,1)
FROM worldlifeexpectancy t1
JOIN worldlifeexpectancy t2
	ON t1.country = t2.country
    AND t1.Year = t2.Year - 1
JOIN worldlifeexpectancy t3
	ON t1.country = t3.country
    AND t1.Year = t3.Year + 1
WHERE t1.`Life expectancy` = '';

UPDATE  worldlifeexpectancy t1
JOIN worldlifeexpectancy t2
	ON t1.country = t2.country
    AND t1.Year = t2.Year - 1
JOIN worldlifeexpectancy t3
	ON t1.country = t3.country
    AND t1.Year = t3.Year + 1
SET t1.`Life expectancy` = ROUND((t2.`Life expectancy` + t3.`Life expectancy`)/2,1)
WHERE t1.`Life expectancy` = '';