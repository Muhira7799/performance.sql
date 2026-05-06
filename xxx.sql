CREATE DATABASE PerformanceDB;
GO

USE PerformanceDB;
GO
CREATE TABLE Departments (
DepartmentID INT PRIMARY KEY ,
Departmentname VARCHAR(100) NOT NULL
);

CREATE TABLE Students (studentID INT PRIMARY KEY,
Studentname VARCHAR(100) NOT NULL,
DepartmentID INT,
FOREIGN KEY (DepartmentID)
REFERENCES Departments(departmentID)
);

CREATE TABLE Courses (courseID INT PRIMARY KEY,
CourseName VARCHAR(100) NOT NULL
);
CREATE TABLE Enrollments (enrollmentID INT PRIMARY KEY,
StudentID INT,
CourseID INT,
Grade CHAR(1),
FOREIGN KEY (StudentID)
REFERENCES Students(studentID),
FOREIGN KEY (CourseID)
REFERENCES Courses(courseID)
);

INSERT INTO Departments VALUES (1,'computer science'); 
INSERT INTO Departments VALUES (2,'information systems');

INSERT INTO Students VALUES (1,'ahmad ali',1);
INSERT INTO Students VALUES (2,'sara hassan',1);
INSERT INTO Students VALUES (3,'omer khalid',2);
INSERT INTO Students VALUES  (4,'mona tarik',2);
INSERT INTO Students VALUES (5,'youssif hani',1);

INSERT INTO Courses VALUES (101,'Database admins');
INSERT INTO Courses VALUES (102,'web technology');
INSERT INTO Courses VALUES (103,'Networking');

INSERT INTO Enrollments VALUES (1,1,101,'A');
INSERT INTO Enrollments VALUES (2,2,102,'B');
INSERT INTO Enrollments VALUES (3,3,101,'A');
INSERT INTO Enrollments VALUES (4,4,103,'C');
INSERT INTO Enrollments VALUES (5,5,102,'B');
INSERT INTO Enrollments VALUES (6,1,102,'A');
INSERT INTO Enrollments VALUES (7,3,103,'B');

SELECT * from departments;
SELECT * FROM COURSES;
SELECT * FROM STUDENTS;
SELECT * FROM Enrollments;

SELECT s.StudentName, c.CourseName, e.Grade
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName = 'Database Administration';


CREATE INDEX idx_Enrollments_StudentID ON Enrollments(StudentID);
CREATE INDEX idx_Enrollments_CourseID ON Enrollments(CourseID);
CREATE INDEX idx_Courses_CourseName ON Courses(CourseName);

SELECT s.StudentName, c.CourseName, e.Grade
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName = 'Database Administration';




SELECT s.StudentName, c.CourseName, e.Grade
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName = 'Database Administration';

