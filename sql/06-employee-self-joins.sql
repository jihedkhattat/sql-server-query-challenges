/* ============================================================================
   SQL Server Query Challenges
   File: 06-employee-self-joins.sql
   Focus: self joins, INNER JOIN, LEFT JOIN, CASE, manager hierarchy
   ============================================================================ */

/* Employee Challenge E01 - Get employees who have a manager, including manager name. */
SELECT
    Employees.Name,
    Employees.ManagerID,
    Employees.Salary,
    Managers.Name AS ManagerName
FROM Employees
INNER JOIN Employees AS Managers
    ON Employees.ManagerID = Managers.EmployeeID;


/* Employee Challenge E02 - Get all employees and show NULL when no manager exists. */
SELECT
    Employees.Name,
    Employees.ManagerID,
    Employees.Salary,
    Managers.Name AS ManagerName
FROM Employees
LEFT JOIN Employees AS Managers
    ON Employees.ManagerID = Managers.EmployeeID;


/* Employee Challenge E03 - Get all employees; if no manager exists, use the
   employee's own name as ManagerName. */
SELECT
    Employees.Name,
    Employees.ManagerID,
    Employees.Salary,
    CASE
        WHEN Managers.Name IS NULL THEN Employees.Name
        ELSE Managers.Name
    END AS ManagerName
FROM Employees
LEFT JOIN Employees AS Managers
    ON Employees.ManagerID = Managers.EmployeeID;


/* Employee Challenge E04 - Get all employees managed by Mohammed. */
SELECT
    Employees.Name,
    Employees.ManagerID,
    Employees.Salary,
    Managers.Name AS ManagerName
FROM Employees
INNER JOIN Employees AS Managers
    ON Employees.ManagerID = Managers.EmployeeID
WHERE Managers.Name = 'Mohammed';
