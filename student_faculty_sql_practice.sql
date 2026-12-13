-- SQL PRACTICE: DDL, DML, DQL, DCL AND TCL
-- MySQL script

CREATE TABLE Faculty (
    Faculty_ID INT PRIMARY KEY,
    Faculty_Name VARCHAR(50),
    Department VARCHAR(30),
    Salary DECIMAL(10,2)
);

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Department VARCHAR(30),
    Age INT,
    Mobile_Number VARCHAR(15)
);

-- Insert one student with only ID and Name (other fields are NULL)
INSERT INTO Student (Student_ID, Student_Name)
VALUES (101, 'Arun');

INSERT INTO Student VALUES
(102, 'Priya', 'IT', 21, '9876543210'),
(103, 'Anu', 'CSE', 19, '9876543211'),
(104, 'Ajay', 'IT', 23, '9876543212'),
(105, 'Rahul', 'AIDS', 20, '9876543213'),
(106, 'Aarthi', 'IT', 22, '9876543214');

-- 3. SELECT
SELECT Student_Name, Department FROM Student;

-- 4. WHERE with AND
SELECT Student_Name FROM Student
WHERE Age > 20 AND Department = 'IT';

-- 5. ORDER BY
SELECT * FROM Student ORDER BY Student_Name ASC;

-- 6. LIKE
SELECT Student_Name FROM Student
WHERE Student_Name LIKE 'A%';

-- 7. DISTINCT
SELECT DISTINCT Department FROM Student;

-- 8. UPDATE
UPDATE Student
SET Department = 'AIDS', Age = 22
WHERE Student_ID = 102;

-- 9. ALTER MODIFY
ALTER TABLE Student MODIFY Age SMALLINT;

-- 10. ALTER DROP
ALTER TABLE Student DROP COLUMN Mobile_Number;

-- 11. DROP TABLE
DROP TABLE Faculty;

-- 12. REVOKE
-- Run separately only if user1 exists and you have privilege:
-- REVOKE SELECT ON your_database.Student FROM 'user1'@'localhost';

-- 13. ROLLBACK
START TRANSACTION;
DELETE FROM Student WHERE Student_ID = 106;
ROLLBACK;

-- 14. COUNT
SELECT COUNT(*) AS Total_Students FROM Student;

-- 15. AVG
SELECT AVG(Age) AS Average_Age FROM Student;
