-- 1)
-- Description:
-- For this challenge you need to create a simple GROUP BY statement, you want to group all the people by their age and count the people who have the same age.
-- people table schema
-- id
-- name
-- age
-- select table schema
-- age [group by]
-- people_count (people count)
-- NOTE: Your solution should use pure SQL. Ruby is used within the test cases to do the actual testing.

-- Solution
-- SQL:
-- SELECT age, COUNT(*) AS people_count
-- FROM people
-- GROUP BY age
;


-- 2)
-- Description:
-- Given a demographics table in the following format:
-- ** demographics table schema **
-- id
-- name
-- birthday
-- race
-- you need to return a table that shows a count of each race represented, ordered by the count in descending order as:
-- ** output table schema **
-- race
-- count 

-- Solution
-- SQL:
-- SELECT race, COUNT(*) AS count
-- FROM demographics
-- GROUP BY race
-- ORDER BY count DESC;


-- 3)
-- Description:
-- Using our monsters table with the following schema:
-- monsters table schema
-- id
-- name
-- legs
-- arms
-- characteristics
-- return the following table:
-- ** output schema**
-- name
-- characteristics
-- Where the name is the original string repeated three times (do not add any spaces), and the characteristics are the original strings in reverse (e.g. 'abc, def, ghi' becomes 'ihg ,fed ,cba').

-- Solution
-- SQL:
-- SELECT 
--   REPEAT(name, 3) AS name,
-- FROM monsters;