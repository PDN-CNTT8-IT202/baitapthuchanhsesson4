CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    sessions INT CHECK (sessions > 0)
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    midterm_score DECIMAL(3,1) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(3,1) CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A', '2002-05-10', 'a@university.edu'),
('Tran Thi B', '2001-09-20', 'b@university.edu'),
('Le Van C', '2003-01-15', 'c@university.edu'),
('Pham Thi D', '2002-12-01', 'd@university.edu'),
('Hoang Van E', '2001-07-07', 'e@university.edu');

INSERT INTO Course (course_name, description, sessions) VALUES
('Database Systems', 'Learn SQL and database design', 20),
('Web Development', 'HTML, CSS, JavaScript basics', 25),
('Data Structures', 'Algorithms and data structures', 30),
('Operating Systems', 'Processes, memory, file systems', 28),
('Computer Networks', 'Network protocols and security', 22);

INSERT INTO Instructor (full_name, email) VALUES
('Dr. Nguyen Van X', 'x@university.edu'),
('Dr. Tran Thi Y', 'y@university.edu'),
('Dr. Le Van Z', 'z@university.edu'),
('Dr. Pham Thi M', 'm@university.edu'),
('Dr. Hoang Van N', 'n@university.edu');

INSERT INTO Enrollment (student_id, course_id, enrollment_date) VALUES
(1, 1, '2026-01-10'),
(1, 2, '2026-01-12'),
(2, 3, '2026-01-15'),
(3, 1, '2026-01-20'),
(4, 4, '2026-01-25');

INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
(1, 1, 7.5, 8.0),
(1, 2, 6.0, 7.0),
(2, 3, 8.0, 9.0),
(3, 1, 5.5, 6.5),
(4, 4, 7.0, 7.5);

UPDATE Student SET email = 'new_a@university.edu' WHERE student_id = 1;

UPDATE Course SET description = 'Advanced SQL and database design' WHERE course_id = 1;

UPDATE Result SET final_score = 8.5 WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment WHERE enrollment_id = 5;

DELETE FROM Result WHERE student_id = 4 AND course_id = 4;

SELECT * FROM Student;

SELECT * FROM Instructor;

SELECT * FROM Course;

SELECT * FROM Enrollment;

SELECT * FROM Result;



