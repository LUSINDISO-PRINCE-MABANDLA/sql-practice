- Exercise 06: JOINs with Movies + Boxoffice
-- Tables: movies (id, title, director, year) + boxoffice (movie_id, rating, domestic_sales, international_sales)
-- Join key: movies.id = boxoffice.movie_id

-- Q1: Find the domestic and international sales for each movie
SELECT title, domestic_sales, international_sales
FROM movies
INNER JOIN boxoffice
ON movies.id = boxoffice.movie_id;

-- Q2: Show sales for movies that did better internationally than domestically
SELECT title, domestic_sales, international_sales
FROM movies
INNER JOIN boxoffice
ON movies.id = boxoffice.movie_id
WHERE domestic_sales < international_sales;

-- Q3: List all movies by their ratings in descending order
SELECT title, rating
FROM movies
INNER JOIN boxoffice
