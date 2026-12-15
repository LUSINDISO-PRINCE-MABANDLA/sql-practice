- SQL Lesson 8: NULLs
-- NULL means UNKNOWN / MISSING, not 0, not empty

-- Task 1: Employees with no building
SELECT Name, Role
FROM Employees
WHERE Building IS NULL;

-- Task 2: Buildings with no employees
SELECT Buildings.Building_name
FROM Buildings
LEFT JOIN Employees
ON Buildings.Building_name = Employees.Building
WHERE Employees.Building IS NULL;
