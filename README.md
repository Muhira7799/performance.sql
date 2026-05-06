
##  Description

This project is a SQL database for managing student performance.

It includes:

* Departments
* Students
* Courses
* Enrollments

##  What this project does

* Creates database and tables
* Inserts sample data
* Performs queries using JOIN
* Uses indexes for performance improvement

##  Files

* `performance.sql` → contains all SQL code

##  How to run

1. Open SQL Server
2. Run the script in `performance.sql`

##  Example Query

This query shows students enrolled in a specific course:

```sql
SELECT s.StudentName, c.CourseName, e.Grade
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName = 'Database admins';
