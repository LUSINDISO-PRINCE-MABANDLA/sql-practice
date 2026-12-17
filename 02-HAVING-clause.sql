-- LESSON 11 - PART 2: THE HAVING CLAUSE
-- Table: employees
-- Columns: id, name, role, building, years_employed

-- NOTES: HAVING vs WHERE

-- WHERE = filter ROWS before grouping
-- HAVING = filter GROUPS after grouping
--
-- You CANNOT use WHERE on an aggregate like SUM() or COUNT()
-- because those values don't exist until AFTER grouping.
-- That's why HAVING exists.
--
-- Execution order:
-- FROM -> WHERE -> GROUP BY -> HAVING -> SELECT
--
-- Pattern:
-- SELECT group_column, AGG_FUNC(column) AS result
-- FROM table
-- WHERE row_condition
-- GROUP BY group_column
-- HAVING group_condition;
--
-- Rule: If you aren't using GROUP BY, a simple WHERE will suffice.

-- TASK 1: Find the number of Artists in the studio (without HAVING)
-- No GROUP BY needed, just filter then count.
SELECT COUNT(*) AS number_of_artists
FROM employees
WHERE role = 'Artist';
-- Result: 5
-- Why COUNT(*)? No specific column is asked for.
-- We just want "how many rows match?"

-- TASK 2: Find the number of Employees of each role
SELECT role, COUNT(*) AS number_of_employees
FROM employees
GROUP BY role;
-- Engineer | 5
-- Artist | 5
-- Manager | 2
-- Designer | 2

-- TASK 3: Find the total number of years employed by all Engineers
-- Using GROUP BY + HAVING (as the lesson wants)
SELECT role, SUM(years_employed) AS total_years
FROM employees
GROUP BY role
HAVING role = 'Engineer';
-- Result: Engineer | 17

-- NOTE: This also works and is faster in real life,
-- because it filters BEFORE grouping:
-- SELECT SUM(years_employed) FROM employees WHERE role = 'Engineer';
-- Both give 17. HAVING version is for practicing HAVING.
