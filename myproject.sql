-- 1. Total number of course enrollments
SELECT COUNT(*) AS total_enrollments FROM enrollments;

-- 2. Total revenue from enrollments
SELECT ROUND(SUM(c.price), 2) AS total_revenue
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id;

-- 3. Most expensive course
SELECT title, price FROM courses ORDER BY price DESC LIMIT 1;

-- 4. Most common course duration (weeks)
SELECT duration_weeks, COUNT(*) AS count
FROM courses
GROUP BY duration_weeks
ORDER BY count DESC
LIMIT 1;

-- 5. Top 5 most enrolled courses
SELECT c.title, COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title
ORDER BY total_enrollments DESC
LIMIT 5;

-- 6. Instructor for each course
SELECT c.title, i.name AS instructor_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id;

-- 7. Top 5 most expensive courses
SELECT title, price FROM courses ORDER BY price DESC LIMIT 5;

-- 8. Students registered after specific date
SELECT * FROM students WHERE registration_date >= '2024-12-01';

-- 9. Number of students enrolled per course
SELECT c.title, COUNT(e.enrollment_id) AS total_enrolled
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY  c.title
ORDER BY total_enrolled DESC;

-- 10. Average rating per course
SELECT c.title, ROUND(AVG(f.rating), 2) AS avg_rating
FROM courses c
JOIN feedback f ON c.course_id = f.course_id
GROUP BY c.course_id, c.title
ORDER BY avg_rating DESC;

-- 11. Courses with more than 10 enrollments
SELECT c.title, COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title
HAVING total_enrollments > 10;

-- select c.title,count(*) as enrollment from courses c inner join enrollments e on c.course_id=e.course_id
-- group by c.title having enrollment>10;
-- 12. Students who gave 5-star feedback and their comments
SELECT s.name, f.comment
FROM feedback f
JOIN students s ON f.student_id = s.student_id
WHERE f.rating = 5;

-- 13. Top 3 instructors by number of enrollments (using subqueries)
SELECT instructor_id, name, total_enrollments
FROM (
    SELECT i.instructor_id,
           i.name,
           (
               SELECT COUNT(*)
               FROM enrollments e
               WHERE e.course_id IN (
                   SELECT course_id
                   FROM courses c
                   WHERE c.instructor_id = i.instructor_id
               )
           ) AS total_enrollments
    FROM instructors i
) AS instructor_enrollments
ORDER BY total_enrollments DESC
LIMIT 3;

-- 14. Number of courses each instructor teaches
SELECT i.name AS instructor, COUNT(c.course_id) AS courses_taught
FROM instructors i
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.name;

-- 15. Monthly enrollment trend (Jan 2025 to Jun 2025)
SELECT DATE_FORMAT(enroll_date, '%Y-%m') AS month, COUNT(*) AS enrollments
FROM enrollments
WHERE enroll_date BETWEEN '2025-01-01' AND '2025-06-30'
GROUP BY month
ORDER BY month;
