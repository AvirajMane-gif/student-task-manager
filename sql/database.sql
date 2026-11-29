create database student_task_manager;

use student_task_manager;

create table students
(
student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
gender varchar(20),
mobile_number varchar(50),
email varchar(50),
course_name varchar(100),
admission_date date
);

INSERT INTO students
(
    first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
VALUES
(
    'Rahul',
    'Patil',
    'Male',
    '9877775645',
    'rahul@test.com',
    'Python',
    CURDATE()
);

INSERT INTO students
(
    first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
VALUES
(
    'Ayush',
    'Chougale',
    'Male',
    '9877775645',
    'ayu@test.com',
    'Python',
    CURDATE()
);

INSERT INTO students
(
    first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
VALUES
(
    'Rahul',
    'Patil',
    'Male',
    '9877775645',
    'rahul@test.com',
    'Python',
    CURDATE()
);

INSERT INTO students
(
    first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
VALUES
(
    'Ayush',
    'Chougale',
    'Male',
    '9877775645',
    'ayu@test.com',
    'Python',
    CURDATE()
);

INSERT INTO students
(
    first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
VALUES
(
    'Vaishnavi',
    'Chougale',
    'Female',
    '12651525522',
    'vaish@test.com',
    'Python',
    CURDATE()
);


select * from students;

CREATE TABLE attendance
(
	attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendance_date DATE,
    attendance_status VARCHAR(20),
    remarks TEXT,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

show tables;
describe attendance;
create table tasks
(
	task_id int auto_increment primary key,
    task_name varchar(100) not null,
    due_date date,
    maximum_marks int not null default 100,
    task_description text
);

show tables;

desc tasks;


CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    marks_obtained INT,
    submission_date DATE,
    submission_status VARCHAR(50),
    remarks TEXT,

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (task_id)
        REFERENCES tasks(task_id)
);

show tables;
desc student_tasks;

create table users
(
	user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password VARCHAR(100),
    full_name VARCHAR(200)
);

INSERT INTO users
(
	username,
    password,
    full_name
)
VALUES
(
	"user",
    "user123",
    "user"

);

select * from users;
select * from students;

	
