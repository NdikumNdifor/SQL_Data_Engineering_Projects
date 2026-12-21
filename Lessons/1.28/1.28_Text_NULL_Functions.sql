-- Character counting
SELECT LENGTH('SQL'),
SELECT CHAR_LENGTH('SQL');

-- Case Conversion
SELECT LOWER('SQL');

SELECT UPPER('sql');


-- SubString/Extraction
SELECT LEFT('SQL', 2);  -----> 'SQ'

SELECT RIGHT('SQL', 2);  -----> 'QL'

SELECT SUBSTRING('SQL', 2, 1); -----> 'Q'


-- Concatenation, glueing text together
SELECT CONCAT('SQL', '-', 'Functions'); -----> 'SQL-Functions'

SELECT CONCAT('SQL' || '-'|| 'Functions'); -----> 'SQL-Functions'


-- Remove White Spaces
SELECT ' SQL '; -----> ' SQL '

SELECT TRIM(' SQL '); -----> 'SQL'

SELECT LTRIM(' SQL '); -------> 'SQL '

SELECT RTRIM(' SQL '); -------> ' SQL'



-- Replacement: Insert text in a string
SELECT REPLACE('SQL', 'Q', '_'); --------> 'S_L'

SELECT REGEXP_REPLACE('SQL', '[A-Z]+', 'sql'); ------>'sql'


FInal Example
-- Final Example - Cleanup this using Text Functions
WITH title_lower AS (
    SELECT
        job_title,
        LOWER(TRIM(job_title)) AS job_title_clean
    FROM job_postings_fact
)

SELECT
    job_title,
    CASE
        WHEN job_title_clean LIKE '%data%'
         AND job_title_clean LIKE '%analyst%' THEN 'Data Analyst'
        WHEN job_title_clean LIKE '%data%'
         AND job_title_clean LIKE '%scientist%' THEN 'Data Scientist'
        WHEN job_title_clean LIKE '%data%'
         AND job_title_clean LIKE '%engineer%' THEN 'Data Engineer'
        ELSE 'Other'
    END AS job_title_category
FROM title_lower
ORDER BY RANDOM()
LIMIT 30;


-- NULL Functions
SELECT NULLIF(10, 20); -----> 10

SELECT NULLIF(10, 10); -----> NULL


-- Practical use case
SELECT
    NULLIF(salary_year_avg, 0),
    NULLIF(salary_hour_avg, 0)
FROM
    job_postings_fact
WHERE salary_year_avg IS NOT NULL OR salary_hour_avg IS NOT NULL
LIMIT 10;


-- Coalesce
SELECT COALESCE(0, 1, 2); -----> 0

SELECT COALESCE(NULL, 1, 2); -----> 1

SELECT COALESCE(NULL, NULL, 2); -------> 2

-- Real world use case of coalesce
SELECT
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080)
FROM
    job_postings_fact
WHERE salary_year_avg IS NOT NULL OR salary_hour_avg IS NOT NULL
LIMIT 10;


-- Final Example - Simplify with Coalesce
SELECT
    job_title_short,
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080) AS standardized_salary,
    CASE
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) IS NULL THEN 'Missing'
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) < 75000 THEN 'Low'
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) < 150000 THEN 'Mid'
        ELSE 'High'
    END AS salary_bucket
FROM job_postings_fact
ORDER BY standardized_salary DESC;







