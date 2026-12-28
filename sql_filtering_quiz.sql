CREATE DATABASE quiz_db;

USE quiz_db;

CREATE TABLE emp (
	id INT PRIMARY KEY,
    name VARCHAR(30),
    city VARCHAR(30),
    salary INT,
    manager_id INT
    );
    
INSERT INTO emp VALUES
(1, 'Rahul', 'Delhi', 45000, NULL),
(2, 'Aakash', 'Gurgaon', 28000, 1),
(3, 'Riya', 'Noida', 52000, 1),
(4, 'Neha', 'Gurgaon', 35000, NULL),
(5, 'Rohit', 'Delhi', 22000, 4),
(6, 'Aman', 'Pune', 60000, 4);

SELECT * FROM emp;







-- Q1
SELECT * FROM emp
WHERE city = 'Gurgaon';

-- Q2
SELECT name, salary FROM emp
WHERE salary BETWEEN 25000 AND 45000;

-- Q3 
SELECT * FROM emp
WHERE name LIKE '%a%'
AND city != 'Delhi';

-- Q4
SELECT DISTINCT city from emp;

-- Q5
SELECT * FROM emp
WHERE city IN ('Delhi', 'Noida')
AND manager_id IS NOT NULL
ORDER BY salary DESC;

-- Q6
SELECT * FROM emp
WHERE city != 'Pune'
ORDER BY salary DESC LIMIT 2;


    