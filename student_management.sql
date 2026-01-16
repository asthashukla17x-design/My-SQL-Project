CREATE DATABASE StudentDB;
USE StudentDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    year INT
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credits INT
);

CREATE TABLE Marks (
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
INSERT INTO Students VALUES
(1, 'Aditi', 'CSE', 2),
(2, 'Rahul', 'Mining', 1),
(3, 'Sneha', 'Mechanical', 3);

INSERT INTO Courses VALUES
(101, 'DBMS', 4),
(102, 'Data Structures', 3),
(103, 'Mining Engineering', 5);

INSERT INTO Marks VALUES
(1, 101, 85),
(1, 102, 78),
(2, 103, 88),
(3, 101, 90);
-- Average marks of each student
SELECT student_id, AVG(marks) AS avg_marks
FROM Marks
GROUP BY student_id;

-- Students scoring above 80
SELECT s.name, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
WHERE m.marks > 80;

-- Students from Mining department
SELECT * FROM Students
WHERE department = 'Mining';
