--## .read [file_path] will run all the script or SQL commands within the "file_path"
.read Lessons/1.21/1.21_DDL_DML_Pt1.sql

-- Helps switch to a different database before dropiping the jobs_mart database.
USE data_jobs;

-- Removing or deleting a database to re-create it from scratch
DROP DATABASE IF EXISTS jobs_mart;



-- Create a new database that does not exist.
CREATE DATABASE IF NOT EXISTS jobs_mart;

-- Display available databases.
SHOW DATABASES;


-- Displaying default schema information
SELECT *
FROM information_schema.schemata;

-- Method1 of creating a schema
CREATE SCHEMA  IF NOT EXISTS jobs_mart.staging;

-- Method2 of creating a schema
USE jobs_mart;
CREATE SCHEMA IF NOT EXISTS staging;

-- Deleting a schema
--DROP SCHEMA staging;

--## Table creation ##--
CREATE TABLE IF NOT EXISTS staging.preferred_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR
);

-- CREATE TABLE IF NOT EXISTS main.preferred_roles (
--     role_id INTEGER,
--     role_name VARCHAR
-- );

SELECT *
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart';

-- Deleting a table
--DROP TABLE IF EXISTS main.preferred_roles;

-- Insert values into table
INSERT INTO staging.preferred_roles (role_id, role_name)
VALUES
    (1, 'Data Engineer'),
    (2, 'Senior Data Engineer'),
    (3, 'Software Engineer');

-- Query all entries from table
SELECT *
FROM staging.preferred_roles;


--### ALTER COMMANDS ###--
ALTER TABLE staging.preferred_roles
ADD COLUMN preferred_role BOOLEAN;

-- ALTER TABLE staging.preferred_roles
-- DROP COLUMN preferred_role;


--### UPDATE COMMAND ###--
UPDATE staging.preferred_roles
SET preferred_role = TRUE
WHERE role_id = 1 OR role_id = 2;

UPDATE staging.preferred_roles
SET preferred_role = FALSE
WHERE role_id = 3;

-- Changing table name
ALTER TABLE staging.preferred_roles
RENAME TO priority_roles;

SELECT *
FROM staging.priority_roles;

-- Renaming a column
ALTER TABLE staging.priority_roles
RENAME preferred_role TO priority_lvl;


ALTER TABLE staging.priority_roles
ALTER COLUMN priority_lvl TYPE INTEGER;
--     SET DEFAULT value_
--     DROP DEFAULT
--     SET NOT NULL

UPDATE staging.priority_roles
SET priority_lvl = 3
WHERE role_id = 3;

SELECT *
FROM staging.priority_roles;






