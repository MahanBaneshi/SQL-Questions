SELECT c.course_id, c.title, d.dept_name, AVG(e.grade) AS average_grade
FROM Course c
JOIN Department d ON c.dept_id = d.dept_id
JOIN Enrollment e ON c.course_id = e.course_id
WHERE e.grade >= 10
GROUP BY c.course_id, c.title, d.dept_name
HAVING AVG(e.grade) >= 14.5
ORDER BY average_grade DESC;
