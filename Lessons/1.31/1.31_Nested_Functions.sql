--#### ARRAYS

-- Array of strings
SELECT ['Python', 'Sql', 'JavaScript'] AS skills_array;
-- Array of integers
SELECT [1, 2, 3, 4] AS integer_array;


SELECT 'Python'
UNION ALL
SELECT 'Sql'
UNION ALL
SELECT 'JavaScript';


WITH skills AS(
    SELECT 'Python' AS skill
    UNION ALL
    SELECT 'Sql'
    UNION ALL
    SELECT 'JavaScript'
)
SELECT skill
FROM skills;


WITH skills AS(
    SELECT 'Python' AS skill
    UNION ALL
    SELECT 'Sql'
    UNION ALL
    SELECT 'JavaScript'
)
SELECT ARRAY_AGG(skill) AS skills_array
FROM skills;


WITH skills AS(
    SELECT 'Python' AS skill
    UNION ALL
    SELECT 'Sql'
    UNION ALL
    SELECT 'JavaScript'
)
SELECT LIST(skill) AS skills_array
FROM skills;


WITH skills AS(
    SELECT 'Python' AS skill
    UNION ALL
    SELECT 'Sql'
    UNION ALL
    SELECT 'JavaScript'
), skills_array AS (
    SELECT ARRAY_AGG(skill ORDER BY skill) AS skills
    FROM skills
)
SELECT 
    skills [1] first_skill,
    skills [2] second_skill,
    skills [3] third_skill
FROM skills_array;



--#### STRUCT/RECORD/ROW: Contains multiple fields
SELECT {skill: 'Python', type: 'programming'} AS skill_struct;

-- Example
SELECT
    STRUCT_PACK (
        skill := 'Python',
        type := 'programming'
    ) AS s;


-- Accessing struct fields
WITH skill_struct AS (
    SELECT
        STRUCT_PACK (
            skill := 'Python',
            type := 'programming'
        ) AS s -- The 's' alias is the column name and so we use it, that is "dot" notation to acces the fields.
)
SELECT
    s.skill AS skill_field,
    s.type AS type_field
FROM skill_struct;


WITH skill_table AS (
    SELECT 'Python' AS skills, 'Programming' AS types
    UNION ALL
    SELECT 'Sql', 'Query Language'
    UNION ALL
    SELECT 'JavaScript', 'Programming'
)
SELECT
    STRUCT_PACK (
        skill := skills,
        type := types
    )
FROM skill_table;



--## Array of structs
SELECT [
    {skill: 'Python', type: 'Programming'},
    {skill: 'SQL', type: 'Query Language'}
] AS skills_array_of_structs;



WITH skill_table AS (
    SELECT 'Python' AS skills, 'Programming' AS types
    UNION ALL
    SELECT 'Sql', 'Query Language'
    UNION ALL
    SELECT 'JavaScript', 'Programming'
), skills_array_structs AS (
    SELECT
        ARRAY_AGG (
            STRUCT_PACK (
                skill := skills,
                type := types
            )
        ) array_struct
    FROM skill_table
)
SELECT
    array_struct[1].skill,
    array_struct[2].type,
    array_struct[3]
FROM skills_array_structs;



---######### MAP #########---
SELECT MAP {'skill':'Python', 'type':'Programming'};

WITH skill_map AS (
    SELECT MAP {'skill':'Python', 'type':'Programming'} AS skill_type
)
SELECT
    skill_type['skill'],
    skill_type['type']
FROM skill_map;




---##### JSON ####------
SELECT
    TO_JSON('{"skill": "Python", "type": "Programming}') AS skill_json;

SELECT
    '{"skill":"Python", "type":"Programming"}'::JSON AS skill_json;



-- EXAMPLE
WITH raw_skill_json AS (
    SELECT
        '{"skill":"Python", "type":"Programming"}'::JSON AS skill_json
)
SELECT
    STRUCT_PACK (
        skill := json_extract_string(skill_json, '$.skill'),
        type := json_extract_string(skill_json, '$.type') 
    )
FROM
    raw_skill_json;





-- JSON to Array of Structs
WITH raw_json AS (
    SELECT
        '[
            {"skill":"python","type":"programming"},
            {"skill":"sql","type":"query_language"},
            {"skill":"r","type":"programming"}
        ]'::JSON AS skills_json
)
SELECT
    ARRAY_AGG(
        STRUCT_PACK(
            skill := json_extract_string(e.value, '$.skill'),
            type := json_extract_string(e.value, '$.type')
        )
        ORDER BY json_extract_string(e.value, '$.skill')
    ) AS skills
FROM raw_json, json_each(skills_json) AS e;




-- Real World Scenarios
-- Final Examples

-- Arrays - Final Example
-- Build a flat skill table for co-workers to access job titles, salary info, and skills in one table
SELECT
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(sd.skills) AS skills_array
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sd.skill_id = sjd.skill_id
GROUP BY ALL;

--Using (Editing) the above query to create a temporary table
CREATE OR REPLACE TEMP TABLE job_skills_array_struct AS
SELECT
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(
        STRUCT_PACK(
            skill_type := sd.type,
            skill_name := sd.skills
        )
    ) AS skills_type
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sd.skill_id = sjd.skill_id
GROUP BY ALL;



-- From the perspective of a data analyst, analyze the median salary per skills.
-- Remember the below
WITH skills AS(
    SELECT 'Python' AS skill
    UNION ALL
    SELECT 'Sql'
    UNION ALL
    SELECT 'JavaScript'
), skills_array AS (
    SELECT ARRAY_AGG(skill ORDER BY skill) AS skills
    FROM skills
)
SELECT 
    skills
FROM skills_array;



WITH flat_skills AS (
    SELECT
        job_id,
        job_title_short,
        salary_year_avg,
        UNNEST(skills_type).skill_type AS skill_type,
        UNNEST(skills_type).skill_name AS skill_name
    FROM
        job_skills_array_struct
)
SELECT
    skill_type,
    MEDIAN(salary_year_avg) AS median_salary
FROM flat_skills
GROUP BY skill_type;







