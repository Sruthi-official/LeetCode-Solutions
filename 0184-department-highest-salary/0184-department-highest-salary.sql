-- Write your PostgreSQL query statement below
SELECT D.name AS Department , E.name AS Employee, Salary 
FROM Department D  JOIN Employee E 
ON D.id = E.departmentID
WHERE (E.departmentID,E.salary) IN (
    SELECT departmentID,MAX(salary)
    FROM Employee
    GROUP BY departmentID
);
