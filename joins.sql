create schema joins;
use joins;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100),
    DepartmentID INT
);
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT
);
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE
);
INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Business Administration'),
(3, 'Mechanical Engineering');

INSERT INTO Students VALUES
(101, 'Hamza', 1),
(102, 'Sara', 2),
(103, 'Ahmed', 1),
(104, 'Sagar', 3),
(105, 'Awais', NULL); -- student without department

INSERT INTO Courses VALUES
(201, 'Databases', 1),
(202, 'Marketing Basics', 2),
(203, 'Thermodynamics', 3),
(204, 'Algorithms', 1);

INSERT INTO Enrollments VALUES
(301, 101, 201, '2024-06-01'),
(302, 102, 202, '2024-06-05'),
(303, 101, 204, '2024-06-10'),
(304, 103, 201, '2024-06-11');

-- INNER JOIN
SELECT Students.Name,Courses.CourseName
FROM Students
INNER JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses ON Enrollments.CourseID = Courses.CourseID;


-- LEFT JOIN
SELECT Students.Name,Courses.CourseName
FROM Students
LEFT JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
LEFT JOIN Courses ON Enrollments.CourseID = Courses.CourseID;


-- RIGHT JOIN
SELECT Students.Name,Courses.CourseName
FROM Students
RIGHT JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
RIGHT JOIN Courses ON Enrollments.CourseID = Courses.CourseID;

-- FULL OUTER JOIN
SELECT Students.Name,Courses.CourseName
FROM Students
LEFT JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
LEFT JOIN Courses ON Enrollments.CourseID = Courses.CourseID

UNION

SELECT Students.Name,Courses.CourseName
FROM Students
RIGHT JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
RIGHT JOIN Courses ON Enrollments.CourseID = Courses.CourseID;

-- SELF JOIN
CREATE TABLE DepartmentCollaboration(
DepartmentD1 INT,
DepartmentD2 INT);

INSERT INTO DepartmentCollaboration
VALUES(1,2),
(1,3),
(2,3);

SELECT d1.DepartmentName AS Department1, d2.DepartmentName as Department2
FROM DepartmentCollaboration dc
JOIN Departments d1 ON dc.DepartmentD1 = d1.DepartmentID
JOIN Departments d2 ON dc.DepartmentD2 = d2.DepartmentID;

-- CROSS JOIN
SELECT Courses.CourseName,Students.Name
FROM Courses
CROSS JOIN Students;

