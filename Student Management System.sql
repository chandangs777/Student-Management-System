DROP DATABASE IF EXISTS TEST;
CREATE DATABASE TEST;
USE TEST;

CREATE TABLE students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  city VARCHAR(50),
  dob DATE
);

CREATE TABLE courses (
  course_id INT AUTO_INCREMENT PRIMARY KEY,
  course_name VARCHAR(100) NOT NULL,
  credits INT
);

CREATE TABLE enrollments (
  enroll_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  enrolled_on DATE DEFAULT (CURRENT_DATE),
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
  FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

CREATE TABLE marks (
  mark_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  marks INT CHECK (marks BETWEEN 0 AND 100),
  grade VARCHAR(3),
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
  FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

CREATE TABLE attendance (
  attendance_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  attendance_percentage DECIMAL(5,2) CHECK (attendance_percentage BETWEEN 0 AND 100),
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
  FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

INSERT INTO students (name, city, dob) VALUES
('Amit Kumar', 'Delhi', '2002-03-14'),
('Sana Verma', 'Mumbai', '2001-07-22'),
('Rohit Singh', 'Kolkata', '2003-01-05'),
('Priya Sharma', 'Bengaluru', '2002-11-30'),
('Karan Patel', 'Ahmedabad', '2001-05-18');

INSERT INTO courses (course_name, credits) VALUES
('Database Systems', 4),
('Data Structures', 3),
('Computer Networks', 3),
('Software Engineering', 3);

INSERT INTO enrollments (student_id, course_id, enrolled_on) VALUES
(1, 1, '2024-07-01'),
(1, 2, '2024-07-01'),
(2, 1, '2024-07-01'),
(2, 3, '2024-07-01'),
(3, 2, '2024-07-01'),
(3, 4, '2024-07-01'),
(4, 1, '2024-07-01'),
(4, 4, '2024-07-01'),
(5, 3, '2024-07-01');

INSERT INTO marks (student_id, course_id, marks, grade) VALUES
(1,1, 88, 'A'),
(1,2, 75, 'B'),
(2,1, 92, 'A'),
(2,3, 64, 'C'),
(3,2, 55, 'C'),
(3,4, 80, 'B'),
(4,1, 45, 'D'),
(4,4, 78, 'B'),
(5,3, 69, 'C');

INSERT INTO attendance (student_id, course_id, attendance_percentage) VALUES
(1,1, 92.50),
(1,2, 88.00),
(2,1, 95.00),
(2,3, 80.00),
(3,2, 70.00),
(3,4, 85.00),
(4,1, 60.00),
(4,4, 90.00),
(5,3, 72.50);

DELIMITER $$
CREATE PROCEDURE get_students_by_city(IN rcity VARCHAR(50))
BEGIN
  SELECT student_id, name, city, dob FROM students WHERE city = rcity;
END $$
DELIMITER ;

DELIMITER $$
CREATE FUNCTION compute_grade(m INT)
RETURNS VARCHAR(2)
DETERMINISTIC
BEGIN
  DECLARE g VARCHAR(2);
  IF m >= 90 THEN SET g = 'A';
  ELSEIF m >= 75 THEN SET g = 'B';
  ELSEIF m >= 60 THEN SET g = 'C';
  ELSEIF m >= 50 THEN SET g = 'D';
  ELSE SET g = 'F';
  END IF;
  RETURN g;
END $$
DELIMITER ;

CREATE VIEW student_avg_marks AS
SELECT s.student_id, s.name, ROUND(AVG(m.marks),2) AS avg_marks
FROM students s
LEFT JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id, s.name;
