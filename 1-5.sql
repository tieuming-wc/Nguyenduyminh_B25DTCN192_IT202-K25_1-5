use eduPro;

select 
    courses.course_name,
    teachers.full_name as teacher_name
from courses
left join teachers
    on courses.teacher_id = teachers.id;
    
select *
from students
where year(date_of_birth) = 2005;

select 
    students.full_name,
    students.id as student_id,
    enrollments.score
from enrollments
join students
    on enrollments.student_id = students.id
join courses
    on enrollments.course_id = courses.id
where courses.course_name = 'Lập trình Web'
order by enrollments.score desc;

select 
    students.full_name as student_name,
    courses.course_name,
    teachers.full_name as teacher_name
from enrollments
join students
    on enrollments.student_id = students.id
join courses
    on enrollments.course_id = courses.id
left join teachers
    on courses.teacher_id = teachers.id;