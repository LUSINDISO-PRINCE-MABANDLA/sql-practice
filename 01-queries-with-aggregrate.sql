 PART 1: QUERIES WITH AGGREGATES
-- Table: employees
-- Columns: id, name, role, building, years_employed

 COUNT(*) / COUNT(column)
-- Counts number of rows in the group.
-- COUNT(*) counts all rows.
-- COUNT(column) counts only non-NULL values in that column.
MIN(column)
-- Finds the smallest numerical value in the column.
 MAX(column)
-- Finds the largest numerical value in the column.
 AVG(column)
-- Finds the average numerical value in the column.
 SUM(column)
-- Finds the sum of all numerical values in the column.
GROUPED AGGREGATE FUNCTIONS
-- Instead of aggregating across ALL rows, you can apply
-- the aggregate function to individual groups of data
-- inside that group.
-- SELECT column_to_group_by, AGG_FUNC(column_to_aggregate)
-- FROM table
-- GROUP BY column_to_group_by;

TASK 1: Find the longest time any employee has been at the studio
 We want ONE number for the whole table, so NO GROUP BY.

SELECT MAX(years_employed) AS longest_time_at_studio
FROM employees;
Result: 13
TASK 2: Find the average years employed for each role
-- We want one average PER role, so GROUP BY role.
-- ------------------------------------------------------
SELECT role, AVG(years_employed) AS avg_years
FROM employees
GROUP BY role;

-- Result:
-- Engineer | 11.5
-- Artist | 8.5
-- Manager | 10.0
-- Designer | 6.0

 TASK 3: Find the total years employed per building
 We want one total PER building, so GROUP BY building.
SELECT building, SUM(years_employed) AS total_years
FROM employees
GROUP BY building;

-- Result:
-- 1e | 29
-- 2w | 36
-- Building 2w has more total years
