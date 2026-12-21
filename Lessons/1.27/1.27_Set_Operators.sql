-- Use the "UNEST" to format the list in table form
/*
"UNION" combines everything from both tables 
and get rid of duplicates while "UNION ALL"
maintains the duplicates */

SELECT UNNEST([1,1,1,2])
UNION
SELECT UNNEST([1,1,3]);


/*
"INTERSECT" keeps non-duplicate matching values or rows
common to both tables
while "INTERSECT ALL" keeps duplicate matching values
*/
SELECT UNNEST([1,1,1,2])
INTERSECT ALL
SELECT UNNEST([1,1,3]);


/*
"EXCEPT" returns rows in A but not in B with duplicates removed
while with "EXCEPT ALL," duplicates are maintained
*/
SELECT UNNEST([1,1,1,2])
EXCEPT ALL
SELECT UNNEST([1,1,3]);


-- Real world scenario
-- Final Example

CREATE TEMP TABLE jobs_2023 AS
SELECT * EXCLUDE (job_id, job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date) = 2023;

SELECT * FROM jobs_2023;


CREATE TEMP TABLE jobs_2024 AS
SELECT * EXCLUDE (job_id, job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date) = 2024;

SELECT * FROM jobs_2024;


--1 Which unique job postings appeared in either 2023 or 2024?
SELECT
    'jobs_2023' AS table_name,
    COUNT(*) AS record_count
FROM jobs_2023
UNION
SELECT
    'jobs_2024' AS table_name,
    COUNT(*) AS record_count
FROM jobs_2024;


SELECT * FROM jobs_2023
UNION
SELECT * FROM jobs_2024;


--2 Which job postings appeared across both years, counting duplicates?
SELECT * FROM jobs_2023
UNION ALL
SELECT * FROM jobs_2024;

--3 Which job postings appeared in 2023 but not in 2024?
SELECT * FROM jobs_2023
EXCEPT
SELECT * FROM jobs_2024;

--4 Which job postings from 2023 remain after subtracting matching 2024 postings one-for-one
SELECT * FROM jobs_2023
EXCEPT ALL
SELECT * FROM jobs_2024;

--5 Which job postings appeared in both 2023 and 2024?
SELECT * FROM jobs_2023
INTERSECT
SELECT * FROM jobs_2024;

--6 Which job postings appeared in both years, preserving duplicate counts?
SELECT * FROM jobs_2023
INTERSECT ALL
SELECT * FROM jobs_2024;

