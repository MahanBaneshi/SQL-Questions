SELECT
    s.student_id,
    c.title AS course_title,
    s.name AS student_name,
    e.grade AS current_score,
    LEAST(e.grade + 1, 20) AS new_score
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Course c ON e.course_id = c.course_id
JOIN Professor p ON c.prof_id = p.prof_id
JOIN Department d ON p.dept_id = d.dept_id
WHERE d.dept_name = 'Computer Science'
ORDER BY
    new_score DESC,
    current_score DESC,
    student_name ASC,
    course_title ASC;
