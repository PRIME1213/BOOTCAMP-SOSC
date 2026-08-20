DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS departments;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT,
    hod_name TEXT
);

INSERT INTO departments (department_id, department_name, hod_name)
VALUES
(1, 'CSE', 'Dr. Mustafa Basthikodi'),
(2, 'CSE-{AI & ML}', 'Dr. Pushpalatha K'),
(3, 'ROBOTICS', 'Dr. Lawrence J Fernandes');

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT,
    credits INTEGER,
    department_id INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO courses (course_id, course_name, credits, department_id)
VALUES
(101, 'Database Management System', 4, 1),
(102, 'Web Development', 3, 1),
(103, 'Data Structures', 4, 1),
(104, 'Artificial Intelligence', 4, 2),
(105, 'Machine Learning', 4, 2),
(106, 'Robotics Fundamentals', 4, 3);

CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    usn TEXT,
    name TEXT,
    age INTEGER,
    department_id INTEGER,
    cgpa REAL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO students (id, usn, name, age, department_id, cgpa)
VALUES
(1, '4SF25CI034', 'Bipul Kumar Gupta', 20, 1, 7.33),
(2, '4SF25CI152', 'Shirpa', 19, 1, 8.18),
(3, '4SF25CS004', 'Abhinash Singh', 20, 2, 6.68),
(4, '4SF25CS123', 'Purav Kanara', 18, 2, 6.66),
(5, '4SF25RA053', 'Shubhanshi Kumari', 20, 3, 7.78),
(6, '4SF25RA033', 'Jishnu Kumar', 19, 3, 5.23),
(7, '4SF25CI033', 'RachanMall', 19, 1, 8.89),
(8, '4SF25CS020', 'Pavan Kumar', 19, 2, 8.10),
(9, '4SF25RA011', 'Abhishek', 19, 3, 9.12),
(10, '4SF25CI120', 'Pooja Sharma', 22, 1, 9.90);

SELECT * FROM students;

SELECT name, cgpa
FROM students;

SELECT *
FROM students
WHERE cgpa > 8.0;

SELECT COUNT(*) AS total_students
FROM students;

SELECT AVG(cgpa) AS average_cgpa
FROM students;

SELECT MAX(cgpa) AS highest_cgpa
FROM students;

SELECT MIN(cgpa) AS lowest_cgpa
FROM students;

SELECT SUM(cgpa) AS total_cgpa
FROM students;

SELECT department_id, COUNT(*) AS student_count
FROM students
GROUP BY department_id;

SELECT department_id, AVG(cgpa) AS average_cgpa
FROM students
GROUP BY department_id;

SELECT
    d.department_name,
    COUNT(s.id) AS student_count
FROM departments d
JOIN students s
ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

SELECT
    d.department_name,
    AVG(s.cgpa) AS average_cgpa
FROM departments d
JOIN students s
ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

SELECT
    s.id,
    s.usn,
    s.name,
    s.age,
    d.department_name,
    s.cgpa
FROM students s
JOIN departments d
ON s.department_id = d.department_id;