 SQLBolt - Exercise 4 + Review 1
-- By Lusindiso Prince Mabandla

-- EXERCISE 4

-- 1. All Pixar directors, alphabetically, no duplicates
SELECT DISTINCT director FROM movies
ORDER BY director ASC;

-- 2. Last 4 Pixar movies released
SELECT title, year FROM movies
ORDER BY year DESC LIMIT 4;

-- 3. First 5 Pixar movies alphabetically
SELECT title FROM movies
ORDER BY title ASC LIMIT 5;

-- 4. Next 5 Pixar movies alphabetically
SELECT title FROM movies
ORDER BY title ASC LIMIT 5 OFFSET 5;

-- REVIEW 1

-- 1. All Canadian cities and their populations
SELECT city, population FROM north_american_cities
WHERE country LIKE "Canada";

-- 2. US cities by latitude, north to south
SELECT city, latitude FROM north_american_cities
WHERE country LIKE "United States"
ORDER BY latitude DESC;

-- 3. Cities west of Chicago, west to east
SELECT city, longitude FROM north_american_cities
WHERE longitude < (SELECT longitude FROM north_american_cities WHERE city = "Chicago")
ORDER BY longitude ASC;

-- 4. Two largest cities in Mexico
SELECT city, population FROM north_american_cities
WHERE country LIKE "Mexico"
ORDER BY population DESC LIMIT 2;

-- 5. 3rd and 4th largest cities in US
SELECT city, population FROM north_american_cities
WHERE country LIKE "United States"
ORDER BY population DESC
LIMIT 2 OFFSET 2;
