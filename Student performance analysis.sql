
-- ==========================================
-- PROJECT: STUDENT PERFORMANCE ANALYSIS
-- DATABASE: MySQL
-- ==========================================

-- 1. CREATE DATABASE
CREATE DATABASE student_performance;

USE student_performance;

-- 2. CREATE STUDENT TABLE
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    age INT
);

-- 3. CREATE MARKS TABLE
CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject VARCHAR(50),
    marks INT,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

-- 4. INSERT STUDENT RECORDS
INSERT INTO students
(student_name, department, age)
VALUES
('Rahul', 'CSE', 21),
('Priya', 'ECE', 22),
('Arjun', 'CSE', 21),
('Sneha', 'IT', 20),
('Kiran', 'ECE', 22),
('Ananya', 'IT', 21);

-- 5. INSERT MARKS RECORDS
INSERT INTO marks
(student_id, subject, marks)
VALUES
(1, 'SQL', 95),
(1, 'Python', 88),
(2, 'SQL', 78),
(2, 'Python', 85),
(3, 'SQL', 92),
(3, 'Python', 90),
(4, 'SQL', 85),
(4, 'Python', 89),
(5, 'SQL', 70),
(5, 'Python', 75),
(6, 'SQL', 98),
(6, 'Python', 96);

-- ==========================================
-- 6. READ OPERATIONS
-- ==========================================

-- Display all students
SELECT * FROM students;

-- Display all marks
SELECT * FROM marks;

-- 7. WHERE CONDITION
SELECT * FROM students
WHERE department = 'CSE';

-- Students scoring above 85
SELECT * FROM marks
WHERE marks > 85;

-- 8. ORDER BY
SELECT * FROM marks
ORDER BY marks DESC;

-- 9. GROUP BY
SELECT department,
COUNT(*) AS total_students
FROM students
GROUP BY department;

-- 10. AVERAGE MARKS BY SUBJECT
SELECT subject,
AVG(marks) AS average_marks
FROM marks
GROUP BY subject;

-- 11. TOP PERFORMING STUDENTS
SELECT
s.student_name,
SUM(m.marks) AS total_marks,
ROUND(AVG(m.marks), 2) AS average_marks
FROM students s
JOIN marks m
ON s.student_id = m.student_id
GROUP BY s.student_id, s.student_name
ORDER BY total_marks DESC;

-- 12. UPDATE OPERATION
UPDATE students
SET age = 22
WHERE student_id = 1;

-- 13. DELETE OPERATION
DELETE FROM marks
WHERE mark_id = 12;

-- 14. FINAL STUDENT REPORT
SELECT
s.student_name,
s.department,
COUNT(m.mark_id) AS subjects_count,
SUM(m.marks) AS total_marks,
ROUND(AVG(m.marks), 2) AS average_marks
FROM students s
JOIN marks m
ON s.student_id = m.student_id
GROUP BY s.student_id, s.student_name, s.department
ORDER BY average_marks DESC;

-- ==========================================
-- END OF PROJECT
-- ==========================================
