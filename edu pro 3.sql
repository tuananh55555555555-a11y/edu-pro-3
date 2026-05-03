CREATE DATABASE edu_pro;
USE edu_pro;

CREATE TABLE teachers (
    teacher_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);

CREATE TABLE courses (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    teacher_id VARCHAR(10),
    credits INT NOT NULL,
    tuition_fee DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_courses_teacher FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE students (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10) NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id VARCHAR(10) PRIMARY KEY,
    student_id VARCHAR(10) NOT NULL,
    course_id VARCHAR(10) NOT NULL,
    enrollment_date DATE NOT NULL,
    score DECIMAL(5,2),
    CONSTRAINT fk_enrollments_student FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollments_course FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO teachers VALUES
('T01','Tran Tuan Anh',1000),
('T02','Tran Thi Xoa',1200),
('T03','Le Van Thinh',1100);

INSERT INTO courses VALUES
('C01','IT Basic','T01',3,500),
('C02','IT Advanced','T01',4,700),
('C03','Database','T02',3,600),
('C04','Networking','T02',3,650),
('C05','Math','T03',2,400),
('C06','Physics',NULL,2,300);

INSERT INTO students VALUES
('S01','Student 1','2005-01-01','Male'),
('S02','Student 2','2005-02-01','Female'),
('S03','Student 3','2005-03-01','Male'),
('S04','Student 4','2005-04-01','Female'),
('S05','Student 5','2005-05-01','Male'),
('S06','Student 6','2005-06-01','Female'),
('S07','Student 7','2005-07-01','Male'),
('S08','Student 8','2005-08-01','Female'),
('S09','Student 9','2005-09-01','Male'),
('S10','Student 10','2005-10-01','Female');

INSERT INTO enrollments VALUES
('E01','S01','C01','2026-04-01',8),
('E02','S02','C01','2026-04-01',7),
('E03','S03','C02','2026-04-02',9),
('E04','S04','C02','2026-04-02',6),
('E05','S05','C03','2026-04-03',8),
('E06','S06','C03','2026-04-03',7),
('E07','S07','C04','2026-04-04',9),
('E08','S08','C04','2026-04-04',8),
('E09','S09','C05','2026-04-05',7),
('E10','S10','C05','2026-04-05',6),
('E11','S01','C03','2026-04-06',9),
('E12','S02','C04','2026-04-06',8),
('E13','S03','C05','2026-04-07',NULL),
('E14','S04','C01','2026-04-07',NULL),
('E15','S05','C02','2026-04-08',7);

SELECT *
FROM students
WHERE date_of_birth > (
    SELECT date_of_birth
    FROM students
    WHERE student_id = 'SV001'
);

SELECT s.full_name, s.student_id, e.score
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2 ON e2.course_id = c2.course_id
    WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);

SELECT s.student_id, s.full_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

DELETE FROM enrollments
WHERE course_id = (
    SELECT course_id FROM courses WHERE course_name = 'Triết học'
);

DELETE FROM courses
WHERE course_name = 'Triết học';