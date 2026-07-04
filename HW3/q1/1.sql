SELECT s.student_id, s.name AS student_name, ROUND(AVG(e.grade),2) AS gpa
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
GROUP BY s.student_id, s.name
ORDER BY gpa DESC
LIMIT 5;
