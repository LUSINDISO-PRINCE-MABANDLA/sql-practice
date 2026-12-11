 Exercise 07: OUTER JOINs with Buildings + Employees
-- Tables: buildings (building_name, capacity) + employees (name, role, building)
-- Key lesson: FROM = the table you want to KEEP ALL of

-- Q1: Find list of all buildings that have employees
-- Only buildings with employees, so INNER JOIN (only matches)
-- Shortcut also works: SELECT DISTINCT building FROM employees;
SELECT DISTINCT building_name
FROM buildings
INNER JOIN employees
ON buildings.building_name = employees.building;

-- Q2: Find list of all buildings and their capacity
-- No JOIN needed, capacity is already in buildings table
SELECT building_name, capacity
FROM buildings;

-- Q3: List all buildings and distinct employee roles in each building (including empty buildings)
-- "including empty" = don't lose anyone = LEFT JOIN
-- Buildings on LEFT = Keep ALL buildings
SELECT DISTINCT building_name, role
FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building;

-- NOTE I LEARNED:
-- LEFT JOIN goes left to right.
-- FROM table = LEFT = the one you keep.
-- Employees RIGHT JOIN Buildings = same as Buildings LEFT JOIN Employees.
-- I flipped it at first and lost the empty buildings, then fixed it.
