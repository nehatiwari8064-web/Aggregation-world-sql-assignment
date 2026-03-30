USE world;
SELECT Countrycode, COUNT(*) AS
total_cities
FROM city
GROUP BY CountryCode;

SELECT Region, SUM(Population) AS
total_population
FROM Country
GROUP BY Region
HAVING SUM(Population)> 200000000;
SELECT Continent, AVG(GNP) AS avg_gnp
FROM Country
GROUP BY Continent
ORDER BY avg_gnp DESC
LIMIT 5;
SELECT c.Continent, COUNT(cl.Language) AS
total_languages
FROM country c
 JOIN Countrylanguage cl ON c.Code=
cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY c.Continent;
SELECT Continent, MAX(GNP) AS max_gnp,
MIN(GNP) AS min_gnp
FROM country
GROUP BY Continent;
SELECT c.Name, AVG(ci.Population) AS
avg_city_population
FROM country c
JOIN city ci ON c.code = ci.CountryCode
GROUP BY c.Name
ORDER BY avg_city_population DESC
LIMIT 1;
SELECT co.Continent,AVG(ci.Population) AS
avg_city_population
FROM country co
JOIN city ci ON co.Code=ci.CountryCode
GROUP BY co.Continent
Having AVG(ci.Population)>200000;
SELECT Continent,
SUM(Population) AS
total_population,
AVG(LifeExpectancy) AS
avg_life_expectancy
FROM country
GROUP BY Continent
ORDER BY avg_life_expectancy DESC;
SELECT Continent,
AVG(LifeExpectancy) AS
avg_life_expectancy,
SUM(Population) AS total_population
FROM country
GROUP BY Continent
Having SUM(Population)>200000000
ORDER BY avg_life_expectancy DESC
LIMIT 3;