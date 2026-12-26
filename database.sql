-- Student Course Registration & Management System
-- Database: university_db
-- This schema matches the PHP files included in this project.

CREATE DATABASE IF NOT EXISTS university_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE university_db;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(150) NOT NULL,
    instructor VARCHAR(120) NOT NULL,
    credits INT NOT NULL DEFAULT 3,
    description TEXT
) ENGINE=InnoDB;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(190) NOT NULL UNIQUE,
    department VARCHAR(120) DEFAULT NULL,
    course_id INT DEFAULT NULL,
    enrollment_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    credits INT NOT NULL DEFAULT 1,
    CONSTRAINT fk_students_courses
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Sample course records
INSERT INTO courses (course_code, course_name, instructor, credits, description) VALUES
('CENG101', 'Introduction to Programming', 'Dr. Alex Morgan', 4, 'Programming fundamentals'),
('CENG202', 'Database Management Systems', 'Dr. Emma Wilson', 3, 'SQL and relational database design'),
('CENG305', 'Web Design and Programming', 'Dr. Noah Brown', 4, 'PHP, HTML, CSS, Bootstrap and JavaScript'),
('CENG301', 'Operating Systems', 'Dr. Olivia Davis', 3, 'Processes, memory management and scheduling'),
('CENG210', 'Data Structures', 'Dr. Liam Miller', 4, 'Core data structures and algorithms');

-- Sample student records
INSERT INTO students (full_name, email, department, course_id, enrollment_date, credits) VALUES
('Alex Johnson', 'alex.johnson@example.com', 'Computer Engineering', 1, '2026-09-15', 4),
('Emma Wilson', 'emma.wilson@example.com', 'Computer Engineering', 2, '2026-09-15', 3),
('Noah Brown', 'noah.brown@example.com', 'Computer Engineering', 3, '2026-09-16', 4),
('Olivia Davis', 'olivia.davis@example.com', 'Computer Engineering', 4, '2026-09-16', 3),
('Liam Miller', 'liam.miller@example.com', 'Computer Engineering', 5, '2026-09-17', 4);
