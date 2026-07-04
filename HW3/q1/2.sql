SELECT prof_id, name, total_students
FROM (
    SELECT p.prof_id, p.name, COUNT(e.student_id) AS total_students
    FROM Professor p
    JOIN Course c ON p.prof_id = c.prof_id
    JOIN Enrollment e ON c.course_id = e.course_id
    GROUP BY p.prof_id, p.name
    ORDER BY total_students DESC
    LIMIT 3 OFFSET 3
) t;
