# Netflix Movies & TV Shows — SQL Data Analysis (SQL Server)
![Netflix SQL Project](logo.png)
An end-to-end exploratory and analytical SQL project built in **Microsoft SQL Server (SSMS)** using the Netflix titles dataset.

## Key SQL Techniques Used

- **DDL & Bulk Loading:** `CREATE TABLE`, `DROP TABLE IF EXISTS`, `BULK INSERT` (UTF-8 / CSV)
- **CTEs & Window Functions:** `WITH` (Common Table Expressions), `RANK() OVER (PARTITION BY ...)`
- **String & Date Cleaning:** `TRY_CAST`, `TRIM`, `REPLACE`, `LOWER`, `DATEADD`
- **Multi-Value Splitting:** `CROSS APPLY` with `STRING_SPLIT`
- **Conditional Aggregation:** `CASE WHEN`, `GROUP BY`, `COUNT(DISTINCT ...)`

## Repository Structure

- `sql/01_ddl_and_bulk_load.sql` — Table creation and CSV ingestion
- `sql/02_exploratory_and_content_analysis.sql` — Content types, ratings, durations, genres, documentaries, missing directors
- `sql/03_time_and_geography_analysis.sql` — Release year filtering, top countries, recent additions, India yearly trends
- `sql/04_text_casting_and_sentiment_analysis.sql` — Director/actor filtering, top 10 Indian movie actors, keyword categorization

## Highlights & Data Quality Notes

- Handled `NULL` values, empty strings (`''`), and leading/trailing whitespace with `TRIM` and safe type conversions via `TRY_CAST`.
- Avoided operator precedence bugs by grouping `OR` conditions in parentheses and using `COUNT(DISTINCT show_id)` where appropriate.
