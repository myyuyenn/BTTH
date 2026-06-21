CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    tuition_fee DECIMAL(10,2)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
-- 10 sinh viên
INSERT INTO students VALUES
(1, 'Nguyen Van An', 'Male', 20),
(2, 'Tran Thi Binh', 'Female', 21),
(3, 'Le Van Cuong', 'Male', 22),
(4, 'Pham Thi Dung', 'Female', 19),
(5, 'Hoang Van Em', 'Male', 23),
(6, 'Nguyen Thi Giang', 'Female', 20),
(7, 'Do Van Hung', 'Male', 24),
(8, 'Le Thi Hoa', 'Female', 22),
(9, 'Tran Van Khoa', 'Male', 21),
(10, 'Pham Thi Lan', 'Female', 20);

-- 5 khóa học
INSERT INTO courses VALUES
(1, 'Java', 5000000),
(2, 'Python', 4500000),
(3, 'MySQL', 4000000),
(4, 'ReactJS', 5500000),
(5, 'Testing', 4800000);

-- 15 bản ghi đăng ký học
INSERT INTO enrollments VALUES
(1, 1, 1, '2025-03-10', 8.5),
(2, 1, 2, '2025-03-12', 7.8),
(3, 2, 1, '2025-03-15', 9.0),
(4, 3, 3, '2025-03-18', 6.5),
(5, 4, 2, '2025-03-20', 8.0),
(6, 5, 4, '2025-03-22', 9.2),
(7, 6, 5, '2025-03-25', 7.0),
(8, 7, 1, '2025-03-28', 8.8),
(9, 8, 3, '2025-03-30', 9.5),
(10, 9, 2, '2025-04-02', 6.8),
(11, 10, 4, '2025-04-05', 8.3),
(12, 3, 5, '2025-04-07', 7.5),
(13, 4, 1, '2025-04-10', 9.1),
(14, 5, 2, '2025-04-12', 8.7),
(15, 6, 3, '2025-04-15', 7.9);

-- Câu 1: Hiển thị toàn bộ sinh viên
SELECT * FROM students;

-- Câu 2: Hiển thị tên và tuổi (Alias)
SELECT full_name AS "Student Name", age AS "Age" FROM students;

-- Câu 3: Cập nhật tuổi sinh viên theo mã
UPDATE students SET age = 25 WHERE student_id = 3;

-- Câu 4: Xóa một bản ghi đăng ký học
DELETE FROM enrollments WHERE enrollment_id = 15;

-- Câu 5: Đếm số lượng sinh viên
SELECT COUNT(*) AS "Total Students" FROM students;

-- Câu 6: Thống kê điểm
SELECT MAX(score) AS "Highest Score",
       MIN(score) AS "Lowest Score",
       AVG(score) AS "Average Score"
FROM enrollments;

-- Câu 7: Tổng học phí của tất cả khóa học
SELECT SUM(tuition_fee) AS "Total Tuition" FROM courses;

-- Câu 8: Đếm số sinh viên theo từng khóa học
SELECT c.course_name AS "Course Name",
       COUNT(e.student_id) AS "Total Students"
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

-- Câu 9: Tính điểm trung bình của từng khóa học
SELECT c.course_name AS "Course Name",
       AVG(e.score) AS "Average Score"
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

-- Câu 10: Tìm khóa học có trên 2 sinh viên
SELECT c.course_name AS "Course Name",
       COUNT(e.student_id) AS "Total Students"
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id) > 2;

-- Câu 11: Sinh viên có điểm cao nhất
SELECT s.full_name AS "Student Name",
       e.score AS "Highest Score"
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.score = (SELECT MAX(score) FROM enrollments);

-- Câu 12: Sinh viên có điểm thấp nhất
SELECT s.full_name AS "Student Name",
       e.score AS "Lowest Score"
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.score = (SELECT MIN(score) FROM enrollments);

-- Câu 13: Sinh viên có điểm cao hơn điểm trung bình
SELECT s.full_name AS "Student Name",
       e.score AS "Score"
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.score > (SELECT AVG(score) FROM enrollments);

-- Câu 14: Khóa học có học phí cao nhất
SELECT * FROM courses
WHERE tuition_fee = (SELECT MAX(tuition_fee) FROM courses);

-- Câu 15: Hiển thị tên sinh viên, khóa học, điểm
SELECT s.full_name AS "Student Name",
       c.course_name AS "Course Name",
       e.score AS "Score"
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Câu 16: Hiển thị tên sinh viên, khóa học, ngày đăng ký
SELECT s.full_name AS "Student Name",
       c.course_name AS "Course Name",
       e.enroll_date AS "Enroll Date"
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Câu 17: Đếm số lượng sinh viên theo từng khóa học
SELECT c.course_name AS "Course Name",
       COUNT(e.student_id) AS "Total Students"
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

-- Câu 18: Tính điểm trung bình từng khóa học
SELECT c.course_name AS "Course Name",
       AVG(e.score) AS "Average Score"
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

-- Câu 19: Khóa học có nhiều sinh viên nhất
SELECT c.course_name AS "Course Name",
       COUNT(e.student_id) AS "Total Students"
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name
ORDER BY Total_Students DESC
LIMIT 1;

-- Câu 20: Sinh viên học nhiều khóa nhất
SELECT s.full_name AS "Student Name",
       COUNT(e.course_id) AS "Total Courses"
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
GROUP BY s.full_name
ORDER BY Total_Courses DESC
LIMIT 1;

-- Câu 21: Sinh viên có điểm cao hơn điểm trung bình của khóa học
SELECT s.full_name AS "Student Name",
       c.course_name AS "Course Name",
       e.score AS "Score"
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.score > (
    SELECT AVG(score)
    FROM enrollments
    WHERE course_id = e.course_id
);
