USE NETFLEX_DATA_SET;
GO

-- 7. Find all the movies/TV shows by director 'Rajiv Chilaka'
SELECT
    type,
    title,
    director
FROM netflix
WHERE director LIKE '%Rajiv Chilaka%';

-- 13. Find how many movies actor 'Salman Khan' appeared in last 10 years
SELECT
    COUNT(DISTINCT show_id) AS CountMoves
FROM netflix
WHERE casts LIKE '%Salman Khan%'
  AND type = 'Movie'
  AND TRY_CAST(date_added AS DATE) >= DATEADD(
      YEAR,
      -10,
      (SELECT MAX(TRY_CAST(date_added AS DATE)) FROM netflix)
  );

-- 14. Find the top 10 actors who have appeared in the highest number of movies produced in India
WITH COUNTMOVIES AS (
    SELECT
        TRIM(ss.value) AS ActorName,
        COUNT(DISTINCT n.show_id) AS NumberMovies
    FROM netflix n
    CROSS APPLY STRING_SPLIT(n.casts, ',') ss
    WHERE n.country LIKE '%India%'
      AND n.type = 'Movie'
      AND n.casts IS NOT NULL
      AND TRIM(n.casts) <> ''
      AND TRIM(ss.value) <> ''
    GROUP BY TRIM(ss.value)
)
SELECT TOP 10
    ActorName,
    NumberMovies
FROM COUNTMOVIES
ORDER BY NumberMovies DESC, ActorName ASC;

-- 15. Categorize content based on 'kill' and 'violence' in description
WITH CTE_Categorize AS (
    SELECT
        show_id,
        description AS TypeContent,
        CASE
            WHEN description IS NOT NULL
                 AND (
                     LOWER(description) LIKE '%kill%'
                     OR LOWER(description) LIKE '%violence%'
                 ) THEN 'Bad'
            ELSE 'Good'
        END AS category
    FROM netflix
)
SELECT
    category,
    COUNT(*) AS COUNT_Items
FROM CTE_Categorize
GROUP BY category
ORDER BY COUNT_Items DESC;