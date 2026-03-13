--Ex 1
SELECT *
FROM student
JOIN takes ON student.ID = takes.ID;

--Ex 2
SELECT 
    student.ID, 
    student.name, 
    COUNT(takes.course_id) AS "Quantidade de cursos"
FROM student
JOIN takes ON student.ID = takes.ID
WHERE student.dept_name = 'Civil Eng.'
GROUP BY student.ID, student.name
ORDER BY "Quantidade de cursos" DESC;

--Ex 3
CREATE VIEW civil_eng_students AS
SELECT 
    student.ID, 
    student.name, 
    COUNT(takes.course_id) AS "Quantidade de cursos"
FROM student
JOIN takes ON student.ID = takes.ID
WHERE student.dept_name = 'Civil Eng.'
GROUP BY student.ID, student.name;
SELECT * FROM civil_eng_students ORDER BY "Quantidade de cursos" DESC;
