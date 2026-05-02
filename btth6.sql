create database edu_pro;
use edu_pro;

create table teachers (
    teacher_id int auto_increment primary key,
    teacher_name varchar(100) not null
);

create table courses (
    course_id int auto_increment primary key,
    course_name varchar(100) not null,
    teacher_id int,
    price decimal(10,2),
    foreign key (teacher_id) references teachers(teacher_id)
);

create table students (
    student_id int auto_increment primary key,
    student_name varchar(100) not null
);

create table enrollments (
    enrollment_id int auto_increment primary key,
    student_id int,
    course_id int,
    semester varchar(20),
    score float,
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);

insert into teachers (teacher_name) values
('nguyen van a'),
('tran thi b'),
('le van c');

insert into courses (course_name, teacher_id, price) values
('sql co ban', 1, 1000000),
('java core', 1, 1200000),
('web development', 2, 1500000),
('data analysis', 3, 2000000);

insert into students (student_name) values
('pham van d'),
('nguyen thi e'),
('le van f'),
('hoang thi g');

insert into enrollments (student_id, course_id, semester, score) values
(1,1,'2024a',6.5),
(1,2,'2024a',7.0),
(1,3,'2024a',4.0),
(2,1,'2024a',8.0),
(2,3,'2024a',3.5),
(3,2,'2024a',5.5),
(3,3,'2024a',4.5),
(3,4,'2024a',6.0),
(4,1,'2024b',9.0),
(4,2,'2024b',8.5),
(4,3,'2024b',7.5);

select t.teacher_name,
       count(c.course_id) as so_luong_khoa_hoc
from teachers t
join courses c on t.teacher_id = c.teacher_id
group by t.teacher_id, t.teacher_name;

select c.course_name,
       count(e.student_id) * c.price as tong_doanh_thu
from courses c
join enrollments e on c.course_id = e.course_id
group by c.course_id, c.course_name, c.price;

select s.student_name,
       e.semester,
       count(e.course_id) as so_mon
from students s
join enrollments e on s.student_id = e.student_id
group by s.student_id, s.student_name, e.semester
having count(e.course_id) >= 3;

select c.course_name,
       avg(e.score) as diem_trung_binh
from courses c
join enrollments e on c.course_id = e.course_id
group by c.course_id, c.course_name
having avg(e.score) < 5.0;