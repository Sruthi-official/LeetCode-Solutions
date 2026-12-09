-- Write your PostgreSQL query statement below
SELECT id ,
CASE 
WHEN p_id ISNULL THEN 'Root'
WHEN id IN (SELECT p_id FROM Tree) THEN 'Inner'
ELSE 'Leaf'
END AS type 
FROM Tree;
