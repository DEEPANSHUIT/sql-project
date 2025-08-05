# 📊 Course-Enrollment-Analysis-Using-SQL

This project presents a comprehensive SQL-based analysis of an online course platform. The analysis is conducted using real-world datasets containing details about courses, enrollments, students, instructors, and feedback.

---

## 📂 Datasets Used

- `courses.csv`: Contains course information such as title, price, duration, and instructor.
- `enrollments.csv`: Records of students enrolled in various courses.
- `students.csv`: Information about students including registration dates.
- `instructors.csv`: Details about course instructors.
- `feedback.csv`: Student feedback with ratings and comments.

---

## 🔍 Questions & SQL Queries

1. **What is the total number of course enrollments?**

```sql
SELECT COUNT(*) AS total_enrollments FROM enrollments;
```

2. **How much total revenue has been earned from enrollments?**

```sql
SELECT ROUND(SUM(c.price), 2) AS total_revenue
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id;
```

3. **Which course is the most expensive?**

```sql
SELECT title, price FROM courses ORDER BY price DESC LIMIT 1;
```

4. **What is the most common course duration (in weeks)?**

```sql
SELECT duration_weeks, COUNT(*) AS count
FROM courses
GROUP BY duration_weeks
ORDER BY count DESC
LIMIT 1;
```

5. **What are the top 5 most enrolled courses?**

```sql
SELECT c.title, COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title
ORDER BY total_enrollments DESC
LIMIT 5;
```

6. **Which instructor is teaching which course?**

```sql
SELECT c.title, i.name AS instructor_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id;
```

7. **What are the 5 most expensive courses?**

```sql
SELECT title, price FROM courses ORDER BY price DESC LIMIT 5;
```

8. **Which students registered after a specific date (**\`\`**)?**

```sql
SELECT * FROM students WHERE registration_date >= '2024-12-01';
```

9. **How many students enrolled per course?**

```sql
SELECT c.title, COUNT(e.enrollment_id) AS total_enrolled
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title
ORDER BY total_enrolled DESC;
```

10. **What is the average rating per course from feedback?**

```sql
SELECT c.title, ROUND(AVG(f.rating), 2) AS avg_rating
FROM courses c
JOIN feedback f ON c.course_id = f.course_id
GROUP BY c.course_id, c.title
ORDER BY avg_rating DESC;
```

11. **Which courses have more than 10 enrollments?**

```sql
SELECT c.title, COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title
HAVING total_enrollments > 10;
```

12. **Which students gave a 5-star feedback and what did they say?**

```sql
SELECT s.name, f.comment
FROM feedback f
JOIN students s ON f.student_id = s.student_id
WHERE f.rating = 5;
```

13. **Who are the top 3 instructors by number of enrollments? (Using Subqueries)**

```sql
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
```

14. **How many courses does each instructor teach?**

```sql
SELECT i.name AS instructor, COUNT(c.course_id) AS courses_taught
FROM instructors i
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.name;
```

15. **What is the monthly enrollment trend (Jan 2025 to Jun 2025)?**

```sql
SELECT DATE_FORMAT(enroll_date, '%Y-%m') AS month, COUNT(*) AS enrollments
FROM enrollments
WHERE enroll_date BETWEEN '2025-01-01' AND '2025-06-30'
GROUP BY month
ORDER BY month;
```

---

## ✅ Skills Applied

- SQL Aggregations & Grouping
- JOINs and Subqueries
- Filtering, Ordering & Limiting results
- Date-based trend analysis
- Real-world data insights from relational databases

