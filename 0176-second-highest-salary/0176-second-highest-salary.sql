-- Write your PostgreSQL query statement below
SELECT DISTINCT MAX(salary) AS SecondHighestSalary 
FROM Employee 
WHERE  salary <
(SELECT MAX(salary )
FROM Employee);
