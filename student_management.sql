CREATE DATABASE StudentManagementDB;

USE StudentManagementDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    department VARCHAR(50),
    age INT,
    city VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    faculty_name VARCHAR(100),
    credits INT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),

    FOREIGN KEY(student_id)
    REFERENCES Students(student_id),

    FOREIGN KEY(course_id)
    REFERENCES Courses(course_id)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks INT,

    FOREIGN KEY(student_id)
    REFERENCES Students(student_id),

    FOREIGN KEY(course_id)
    REFERENCES Courses(course_id)
);

INSERT INTO Students(student_name, department, age, city)
VALUES
('Rohith', 'Computer Science', 21, 'Hyderabad'),
('Akhil', 'Electronics', 22, 'Bangalore'),
('Sneha', 'Mechanical', 20, 'Chennai');

INSERT INTO Courses(course_name, faculty_name, credits)
VALUES
('Database Management System', 'Dr. Kumar', 4),
('Operating Systems', 'Dr. Rao', 3),
('Computer Networks', 'Dr. Sharma', 4);

INSERT INTO Enrollments(student_id, course_id, semester)
VALUES
(1, 1, 'Semester 1'),
(1, 2, 'Semester 1'),
(2, 3, 'Semester 2'),
(3, 1, 'Semester 1');

INSERT INTO Marks(student_id, course_id, marks)
VALUES
(1, 1, 90),
(1, 2, 85),
(2, 3, 88),
(3, 1, 92);

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Enrollments;

SELECT * FROM Marks;

SELECT
    Students.student_name,
    Courses.course_name,
    Marks.marks

FROM Marks

INNER JOIN Students
ON Marks.student_id = Students.student_id

INNER JOIN Courses
ON Marks.course_id = Courses.course_id;

SELECT AVG(marks) AS Average_Marks
FROM Marks;

SELECT MAX(marks) AS Highest_Marks
FROM Marks;

SELECT COUNT(*) AS Total_Students
FROM Students;

CREATE VIEW StudentResults AS
SELECT
    Students.student_name,
    Courses.course_name,
    Marks.marks

FROM Marks

INNER JOIN Students
ON Marks.student_id = Students.student_id

INNER JOIN Courses
ON Marks.course_id = Courses.course_id;

SELECT * FROM StudentResults;