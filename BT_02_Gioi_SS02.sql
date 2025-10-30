--Tạo database ElearningDB
CREATE DATABASE ElearningDB;
--Tạo schema elearning
CREATE SCHEMA elearning;
-- 2a. Bảng Students (Sinh viên)
CREATE TABLE elearning.Students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- 2b. Bảng Instructors (Giảng viên)
CREATE TABLE elearning.Instructors (
    instructor_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- 2c. Bảng Courses (Khóa học)
CREATE TABLE elearning.Courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    instructor_id INTEGER NOT NULL,
    
    -- Khóa ngoại: Liên kết với giảng viên
    FOREIGN KEY (instructor_id) REFERENCES elearning.Instructors(instructor_id) 
        ON DELETE CASCADE
);

-- 2d. Bảng Enrollments (Đăng ký học - BẢNG TRUNG GIAN N-N)
-- Bẻ gãy quan hệ N-N giữa Students và Courses
CREATE TABLE elearning.Enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enroll_date DATE NOT NULL DEFAULT CURRENT_DATE,
    
    -- Khóa ngoại: Liên kết với sinh viên
    FOREIGN KEY (student_id) REFERENCES elearning.Students(student_id) 
        ON DELETE CASCADE,
    
    -- Khóa ngoại: Liên kết với khóa học
    FOREIGN KEY (course_id) REFERENCES elearning.Courses(course_id) 
        ON DELETE CASCADE,
    
    -- Đảm bảo sinh viên không đăng ký trùng khóa học
    UNIQUE (student_id, course_id)
);

-- 2e. Bảng Assignments (Bài tập)
CREATE TABLE elearning.Assignments (
    assignment_id SERIAL PRIMARY KEY,
    course_id INTEGER NOT NULL,
    title VARCHAR(100) NOT NULL,
    due_date DATE NOT NULL,
    
    -- Khóa ngoại: Liên kết với khóa học
    FOREIGN KEY (course_id) REFERENCES elearning.Courses(course_id) 
        ON DELETE CASCADE
);

-- 2f. Bảng Submissions (Nộp bài - BẢNG TRUNG GIAN N-N)
-- Bẻ gãy quan hệ N-N giữa Students và Assignments
CREATE TABLE elearning.Submissions (
    submission_id SERIAL PRIMARY KEY,
    assignment_id INTEGER NOT NULL,
    student_id INTEGER NOT NULL,
    submission_date DATE NOT NULL DEFAULT CURRENT_DATE,
    grade NUMERIC(5,2) CHECK (grade >= 0 AND grade <= 100),
    
    -- Khóa ngoại: Liên kết với bài tập
    FOREIGN KEY (assignment_id) REFERENCES elearning.Assignments(assignment_id) 
        ON DELETE CASCADE,
    
    -- Khóa ngoại: Liên kết với sinh viên
    FOREIGN KEY (student_id) REFERENCES elearning.Students(student_id) 
        ON DELETE CASCADE,
    
    -- Đảm bảo sinh viên không nộp trùng bài tập
    UNIQUE (assignment_id, student_id)
);