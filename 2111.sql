create database Training_Management;
use Training_Management;
create table course (
  course_id char(10) primary key,
  course_name varchar(100),
  category varchar(100),
  start_date date,
  end_date date,
  fee float 
);
use Training_Management;
CREATE TABLE Students (
    student_id CHAR(10) PRIMARY KEY, 
    student_full_name VARCHAR(150) NOT NULL, 
    student_email VARCHAR(255) UNIQUE, 
    student_phone VARCHAR(15) UNIQUE, 
    student_dob DATE, 
    gender ENUM('Male', 'Female', 'Other')
);

use Training_Management;
create table Enrollment(
 enrollment_id int primary key auto_increment,
 student_id char(10) not null,
 FOREIGN KEY (student_id) REFERENCES Students(student_id),
 course_id char(10) not null,
 FOREIGN KEY (course_id) REFERENCES course(course_id),
 enroll_date date,
 enrollment_status enum ("Confirmed",  "Cancelled","Pending"),
 slot_count int not null default(1)
 );
use Training_Management;
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    FOREIGN KEY (enrollment_id) REFERENCES Enrollment (enrollment_id),
    payment_method ENUM('Credit Card', 'Bank Transfer', 'Cash'),
    payment_amount FLOAT,
    payment_date DATE,
    payment_status ENUM('Success', 'Failed', 'Pending')
);

insert into course
values( "COU0000001","quản trị kinh doanh"," quản lí dữ liệu","2025-10-20","2029-11-25","9000000"),
( "COU0000002","quản trị kinh doanh","phân tích dữ liệu","2025-10-20","2029-11-25","9000000"),
( "COU0000003","quản trị kinh doanh","quản trị căn bản","2025-10-20","2029-11-25","9000000"),
( "COU0000004","công nghệ thông tin"," giải tích","2025-10-20","2029-11-25","9000000"),
( "COU0000005","công nghệ thông tin"," code căn bản","2025-10-20","2029-11-25","9000000");

insert into Students
values( "STU000001","Nguyễn Bảo Châu","chaubong000@gmail.com","0911581688","2007-10-20","Female"),
( "STUBC00002","Nguyễn Đức Minh","ducminh0511@gamil.com","0911581777","2007-11-05","Male"),
( "STUBC00003","Nguyễn Ngọc Linh","ngoclinh2310@gmail.com","0913457888","2007-10-23","Female"),
( "STU0000004","Trần Đức Minh","tdm2007@gmail.com","0978671689","2007-11-20","Male"),
( "STU0000005","Đào Bảo Ngọc","ngocbbao000@gmail.com","0915589788","2007-04-10","Female");

insert into Enrollment
values ("1","STU0000001","COU0000001","2025-10-28","Confirmed","1"),
("2","STU0000002","COU0000002","2025-10-28","Confirmed","1"),
("3","STU0000003","COU0000003","2025-11-20","Cancelled","1"),
("4","STU0000004","COU0000004","2025-11-20","Pending","1"),
("5","STU0000005","COU0000005","2025-11-20","Cancelled","1");

insert into Payments
values ("1","1","Credit Card","9000000.00","2025-10-30","Success"),
("2","2","Bank Transfer","9000000.00","2025-10-30","Success"),
("3","3","Bank Transfer","9000000.00","2025-10-30","Success"),
("4","4","Cash","9000000.00","2025-10-30","Success"),
("5","5","Cash","9000000.00","2025-10-30","Success");

update payments
set payment_status='success'
where payment_amount>0 and payment_method like 'Credit Card';

update payments
set payment_status='Pending'
where payment_amount<100 and payment_method like 'Bank Transfer';

update payments
set payment_status='Pending'
where payment_date < '2025-10-30';

delete from payments
where payment_status like 'Cash' and payment_method like 'Peding';

select 
s.student_id,
s.student_full_name,
s.student_email,
s.student_dob,
s.genderS
from student s
order by
    s.student_full_name asc
LIMIT 5;


























