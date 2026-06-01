CREATE TABLE students(
    matricola INT PRIMARY KEY, 
    first_name VARCHAR(10),
    last_name VARCHAR(10),
    date_of_birth DATE,
    email VARCHAR(10)
);

CREATE TABLE professors(
    professor_id INT PRIMARY KEY, 
    first_name VARCHAR(10),
    last_name VARCHAR(10),
    email VARCHAR(10)
);

CREATE TABLE courses(
    course_id INT PRIMARY KEY, 
    course_name VARCHAR(10),
    credits INT,
    professor_id INT, 
    FOREIGN KEY (professor_id) REFERENCES professors(professor_id)
);

CREATE TABLE enrollments(
    matricola INT,
    FOREIGN KEY (matricola) REFERENCES students(matricola),
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    enrollment_date DATE,
    final_grade INT,
    CONSTRAINT Controlla_voto CHECK (final_grade >= 18 AND final_grade <= 30),
    attendance_count INT,
    PRIMARY KEY (matricola, course_id)
);

ALTER TABLE courses
MODIFY course_name VARCHAR(40);

