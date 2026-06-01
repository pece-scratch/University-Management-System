# University Management System

## Project Overview

This project is a relational database designed for managing a university environment. It was developed using SQL and includes students, professors, courses, and enrollments.

The goal of the project is to store academic information and perform analytical queries on student performance, course participation, and professor statistics.

## Database Structure

The database consists of four main tables:

### Students

Stores student information:

* Matricola (Primary Key)
* First Name
* Last Name
* Date of Birth
* Email

### Professors

Stores professor information:

* Professor ID (Primary Key)
* First Name
* Last Name
* Email

### Courses

Stores course information:

* Course ID (Primary Key)
* Course Name
* Credits
* Professor ID (Foreign Key)

### Enrollments

Stores student enrollments and academic results:

* Matricola (Foreign Key)
* Course ID (Foreign Key)
* Enrollment Date
* Final Grade
* Attendance Count

Composite Primary Key:

* (Matricola, Course ID)

## Entity Relationship Diagram

The ER diagram is available in the file:

`er_diagram.png`

## SQL Concepts Used

This project includes:

* Primary Keys
* Foreign Keys
* Composite Keys
* One-to-Many Relationships
* Many-to-Many Relationships
* INNER JOIN
* LEFT JOIN
* Aggregate Functions
* GROUP BY
* HAVING
* ORDER BY
* LIMIT
* Subqueries
* COUNT(DISTINCT)
* CHECK Constraints

## Example Queries

Some analyses performed on the database include:

* Students and their enrolled courses
* Number of courses attended by each student
* Average grade per student
* Average grade per course
* Best-performing professor
* Courses with low enrollment
* Students performing above their personal average
* Students performing above the university average

## Project Files

* `schema.sql` → Database schema definition
* `insert_data.sql` → Sample data population
* `queries.sql` → Analytical SQL queries
* `er_diagram.png` → Database diagram

## Author

Michael Federico Scardina
