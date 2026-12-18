Task 1: Find the number of movies each director has directed
SELECT Director, COUNT(*) AS Movies_Directed
FROM Movies
GROUP BY Director;

-- Task 2: Find the total domestic and international sales per director
SELECT Director, SUM(Domestic_sales + International_sales) AS Cumulative_sales_from_all_movies
FROM Movies
INNER JOIN Boxoffice
ON Movies.Id = Boxoffice.Movie_id
GROUP BY Director;
