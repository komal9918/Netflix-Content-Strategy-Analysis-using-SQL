################## Netflix Content Strategy Analysis Using SQL ###################

create database Netflix;
use  Netflix;
select * from netflix_titles;

# 1) Count the number of Movies vs TV Shows
SELECT type,COUNT(*) AS total_count
FROM netflix_titles
GROUP BY type;

# 2)Find the most common rating for movies and TV shows
SELECT type, rating
FROM (SELECT type, rating, COUNT(*) AS rating_count,
ROW_NUMBER() OVER (PARTITION BY type ORDER BY COUNT(*) DESC) AS rn
FROM netflix_titles
GROUP BY type, rating) t
WHERE rn = 1;

# 3)  List all movies released in a specific year (e.g., 2020)
SELECT *
FROM netflix_titles
WHERE type = 'Movie'
AND release_year = 2020;

# 4) Find the top 5 countries with the most content on Netflix
SELECT country,COUNT(*) AS total_content
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_content DESC
LIMIT 5;

# 5) Identify the longest movie
SELECT title, duration
FROM netflix_titles
WHERE type = 'Movie'
ORDER BY CAST(REPLACE(duration, ' min', '') AS UNSIGNED) DESC
LIMIT 1;

# 6) Find content added in the last 5 years
SELECT *
FROM netflix_titles
WHERE STR_TO_DATE(date_added, '%M %d, %Y') >= DATE_SUB(CURDATE(), INTERVAL 5 YEAR);

# 7) Find all the movies/TV shows by director 'Rajiv Chilaka'!
SELECT *
FROM netflix_titles
WHERE director = 'Rajiv Chilaka';

# 8)  List all TV shows with more than 5 seasons
SELECT title, duration
FROM netflix_titles
WHERE type = 'TV Show'
AND CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) > 5;

# 9)  Count the number of content items in each genre
SELECT listed_in AS genre, COUNT(*) AS total_content
FROM netflix_titles
GROUP BY listed_in
ORDER BY total_content DESC;

# 10)Find each year and the average numbers of content release in India on netflix. 
-- return top 5 year with highest avg content release!
SELECT release_year, COUNT(*) AS total_content
FROM netflix_titles
WHERE country LIKE '%India%'
GROUP BY release_year
ORDER BY total_content DESC
LIMIT 5;

# 11) List all movies that are documentaries
SELECT *
FROM netflix_titles
WHERE type = 'Movie'
AND listed_in LIKE '%Documentaries%';

# 12)  Find all content without a director
SELECT *
FROM netflix_titles
WHERE director IS NULL
OR director = '';

# 13) Find how many movies actor 'Salman Khan' appeared in last 10 years!
SELECT COUNT(*) AS total_movies
FROM netflix_titles
WHERE type = 'Movie'
AND release_year >= YEAR(CURDATE()) - 10
AND cast LIKE '%Salman Khan%';

# 14) Find the top 10 actors who have appeared in the highest number of movies produced in India.
SELECT cast, COUNT(*) AS movie_count
FROM netflix_titles
WHERE type = 'Movie'
AND country LIKE '%India%'
GROUP BY cast
ORDER BY movie_count DESC
LIMIT 10;

# 15) Categorize the content based on the presence of the keywords 'kill' and 'violence' in 
-- the description field. Label content containing these keywords as 'Bad' and all other 
-- content as 'Good'. Count how many items fall into each category.
SELECT 
    CASE 
        WHEN description LIKE '%kill%' 
          OR description LIKE '%violence%' 
        THEN 'Bad'
        ELSE 'Good'
    END AS category,
    COUNT(*) AS total_count
FROM netflix_titles
GROUP BY category;


###################################### THANK YOU #############################33