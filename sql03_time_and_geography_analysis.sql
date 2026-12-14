USE NETFLEX_DATA_SET;
GO

-- 3. List all movies released in a specific year (e.g., 2020)
SELECT
    type,
    title AS MovieTitlePerDate,
    release_year,
    TRY_CAST(date_added AS DATE) AS DateAdded
FROM netflix
WHERE type = 'Movie'
  AND release_year = 2020
ORDER BY TRY_CAST(date_added AS DATE) ASC, title ASC;

-- 4. Find the top 5 countries with the most content on Netflix
SELECT TOP 5
    country,
    COUNT(*) AS TotalCount
FROM netflix
WHERE country IS NOT NULL
  AND TRIM(country) <> ''
GROUP BY country
ORDER BY TotalCount DESC;

-- 6. Find content added in the last 5 years
SELECT
    type,
    title,
    TRY_CAST(date_added AS DATE) AS DateAdded
FROM netflix
WHERE TRY_CAST(date_added AS DATE) IS NOT NULL
  AND TRY_CAST(date_added AS DATE) >= DATEADD(
      YEAR,
      -5,
      (SELECT MAX(TRY_CAST(date_added AS DATE)) FROM netflix)
  )
ORDER BY TRY_CAST(date_added AS DATE) DESC;

-- 10. Find each year and the average/share of content release in India on Netflix (Top 5)
WITH IndiaYearly AS (
    SELECT
        TRY_CAST(release_year AS INT) AS releaeYear,
        COUNT(show_id) AS total_titles
    FROM netflix
    WHERE country LIKE '%India%'
      AND release_year IS NOT NULL
      AND title IS NOT NULL
    GROUP BY TRY_CAST(release_year AS INT)
)
SELECT TOP 5
    releaeYear,
    total_titles,
    CAST(total_titles * 100.0 / SUM(total_titles) OVER () AS DECIMAL(5, 2)) AS PCT
FROM IndiaYearly
ORDER BY total_titles DESC;