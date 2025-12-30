CREATE DATABASE IF NOT EXISTS ex2;
USE ex2;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(100) NOT NULL,
    phone VARCHAR(12) NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    number_of_credits INT NOT NULL CHECK (number_of_credits > 0)
);

CREATE TABLE enrollment (
    student_id INT,
    course_id INT,
    grade DECIMAL(4,2) DEFAULT 0,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

INSERT INTO students (fullname, phone, email)
VALUES
('Trinh Khac Hung','0225416737','meoemo@gmail.com'),
('Nguyen Hoang Nhat','033652615','nhat666727@gmail.com'),
('Ha Quang Huy','0998765432','hahuy666727@gmail.com'),
('Hoang Thien Son','098765456','hung666727@gmail.com'),
('Nguyen Minh Duy','098765456','duysec666727@gmail.com');

INSERT INTO course VALUES
(101,'MySQL Basic',3),
(102,'Web Development',4),
(103,'Data Structure',3),
(104,'Software Engineering',2),
(105,'ReactJS',3);

INSERT INTO enrollment VALUES
(1,101,8.5),
(2,103,7.0),
(3,102,6.5),
(4,104,9.0),
(5,105,8.0);

UPDATE enrollment
SET grade = 9.0
WHERE student_id = 2 AND course_id = 103;
SELECT fullname, email, phone
FROM students;
DELETE FROM course
WHERE course_id = 101;


