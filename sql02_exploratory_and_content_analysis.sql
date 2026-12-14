USE NETFLEX_DATA_SET;
GO

-- 1. Count the number of Movies vs TV Shows
SELECT
    type,
    COUNT(show_id) AS NOofMovies
FROM netflix
WHERE type IS NOT NULL
GROUP BY type;

-- 2. Find the most common rating for movies and TV shows
WITH CTE_Rating AS (
    SELECT
        type,
        rating,
        COUNT(*) AS TotalCount,
        RANK() OVER (PARTITION BY type ORDER BY COUNT(*) DESC) AS rnk
    FROM netflix
    WHERE type IS NOT NULL
      AND rating IS NOT NULL
    GROUP BY type, rating
)
SELECT
    type,
    rating,
    TotalCount
FROM CTE_Rating
WHERE rnk = 1;

-- 5. Identify the longest movie
WITH CTE_Longest_Movies AS (
    SELECT
        type,
        title,
        duration,
        TRY_CAST(TRIM(REPLACE(duration, 'min', '')) AS INT) AS MovieTime
    FROM netflix
    WHERE type = 'Movie'
      AND duration IS NOT NULL
)
SELECT
    type,
    title,
    duration
FROM CTE_Longest_Movies
WHERE MovieTime > 200
ORDER BY MovieTime DESC;

-- 8. List all TV shows with more than 5 seasons
WITH TVShowSeasons AS (
    SELECT
        type,
        title,
        duration,
        TRY_CAST(
            TRIM(REPLACE(REPLACE(duration, 'Seasons', ''), 'Season', '')) AS INT
        ) AS Seasons
    FROM netflix
    WHERE type = 'TV Show'
      AND duration IS NOT NULL
)
SELECT
    type,
    title,
    Seasons
FROM TVShowSeasons
WHERE Seasons > 5
ORDER BY Seasons DESC, title ASC;

-- 9. Count the number of content items in each genre
SELECT
    type,
    listed_in,
    COUNT(*) AS TotalContent
FROM netflix
WHERE type IS NOT NULL
  AND listed_in IS NOT NULL
GROUP BY type, listed_in
ORDER BY TotalContent DESC;

-- 11. List all movies that are documentaries
SELECT
    type,
    title,
    listed_in
FROM netflix
WHERE type = 'Movie'
  AND listed_in LIKE '%Documentaries%'
  AND title IS NOT NULL
ORDER BY title;

-- 12. Find all content without a director
SELECT
    type,
    title
FROM netflix
WHERE (director IS NULL OR TRIM(director) = '')
  AND type IS NOT NULL
  AND title IS NOT NULL
ORDER BY title;