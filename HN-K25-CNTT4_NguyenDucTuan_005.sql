-- Tạo database và sử dụng
create database hackathon;
use hackathon;

-- Phần 1
-- Bảng department
create table department(
dept_id varchar(5) primary key not null,
dept_name varchar(100) not null unique,
location varchar(100) not null,
manager_name  varchar(50) not null
);

-- Bảng employee
create table employee(
emp_id varchar(5) primary key not null,
emp_name varchar(50) not null,
dob date not null,
email varchar(100) not null unique,
phone varchar(15) not null unique,
dept_id varchar(5) not null,
foreign key (dept_id) references department(dept_id)
);

-- Bảng project
create table project(
project_id varchar(5) primary key not null,
project_name varchar(20) not null unique,
start_date date not null,
end_date date  not null,
budget decimal(10,2) not null
);

-- Bảng assignment
create table assignment(
assignment_id int primary key not null auto_increment,
emp_id varchar(5) not null,
project_id varchar(5) not null,
`role` varchar(20) not null,
hours_worked int not null,
foreign key (emp_id) references employee(emp_id),
foreign key (project_id) references project(project_id)
);

-- Thêm dữ liệu bảng department
INSERT INTO `hackathon`.`department` (`dept_id`, `dept_name`, `location`, `manager_name`) 
VALUES ('D01', 'IT', 'Floor 5', 'Nguyen Van An');
INSERT INTO `hackathon`.`department` (`dept_id`, `dept_name`, `location`, `manager_name`) 
VALUES ('D02', 'HR', 'Floor 2', 'Tran Thi Binh');
INSERT INTO `hackathon`.`department` (`dept_id`, `dept_name`, `location`, `manager_name`)
VALUES ('D03', 'Sales', 'FLoor 1', 'Le Van Cuong');
INSERT INTO `hackathon`.`department` (`dept_id`, `dept_name`, `location`, `manager_name`) 
VALUES ('D04', 'Marketing', 'Floor 3', 'Pham Thi Duong');
INSERT INTO `hackathon`.`department` (`dept_id`, `dept_name`, `location`, `manager_name`) 
VALUES ('D05', 'Finance', 'Floor 4', 'Hoang Van Tu');

-- Thêm dữ liệu bảng employee
INSERT INTO `hackathon`.`employee` (`emp_id`, `emp_name`, `dob`, `email`, `phone`, `dept_id`) 
VALUES ('E001', 'Nguyen Van Tuan', '1990-01-01', 'tuan@mail.com', '0901234567', 'D01');
INSERT INTO `hackathon`.`employee` (`emp_id`, `emp_name`, `dob`, `email`, `phone`, `dept_id`) 
VALUES ('E002', 'Tran Thi Lan', '1995-05-05', 'lan@mail.com', '0902345678', 'D02');
INSERT INTO `hackathon`.`employee` (`emp_id`, `emp_name`, `dob`, `email`, `phone`, `dept_id`) 
VALUES ('E003', 'Le Minh Khoi', '1992-10-10', 'khoi@mail.com', '0903456789', 'D01');
INSERT INTO `hackathon`.`employee` (`emp_id`, `emp_name`, `dob`, `email`, `phone`, `dept_id`) 
VALUES ('E004', 'Pham Hoang Nam', '1998-12-12', 'nam@mail.com', '0904567890', 'D03');
INSERT INTO `hackathon`.`employee` (`emp_id`, `emp_name`, `dob`, `email`, `phone`, `dept_id`) 
VALUES ('E005', 'Vu Minh Ha', '1996-07-07', 'ha@mail.com', '0905678901', 'D01');


-- Thêm dữ liệu bảng project
INSERT INTO `hackathon`.`project` (`project_id`, `project_name`, `start_date`, `end_date`, `budget`) 
VALUES ('P001', 'Website Redesign', '2025-01-01', '2025-06-01', '50000.00');
INSERT INTO `hackathon`.`project` (`project_id`, `project_name`, `start_date`, `end_date`, `budget`) 
VALUES ('P002', 'Mobile App Dev', ' 2025-02-01', '2025-08-01', '80000.00');
INSERT INTO `hackathon`.`project` (`project_id`, `project_name`, `start_date`, `end_date`, `budget`) 
VALUES ('P003', 'HR System', '2025-03-01', '2025-09-01', '30000.00');
INSERT INTO `hackathon`.`project` (`project_id`, `project_name`, `start_date`, `end_date`, `budget`) 
VALUES ('P004', 'Marketing Campaign', '2025-04-01', '2025-05-01', '10000.00');
INSERT INTO `hackathon`.`project` (`project_id`, `project_name`, `start_date`, `end_date`, `budget`) 
VALUES ('P005', 'AI Research', '2025-05-01', '2025-12-31', '100000.00');

-- Thêm dữ liệu bảng assignment
INSERT INTO `hackathon`.`assignment` (`assignment_id`, `emp_id`, `project_id`, `role`, `hours_worked`) 
VALUES ('1', 'E001', 'P001', 'Developer', '150');
INSERT INTO `hackathon`.`assignment` (`assignment_id`, `emp_id`, `project_id`, `role`, `hours_worked`) 
VALUES ('2', 'E003', 'P001', 'Tester', '100');
INSERT INTO `hackathon`.`assignment` (`assignment_id`, `emp_id`, `project_id`, `role`, `hours_worked`) 
VALUES ('3', 'E001', 'P002', 'Tech Lead', '200');
INSERT INTO `hackathon`.`assignment` (`assignment_id`, `emp_id`, `project_id`, `role`, `hours_worked`) 
VALUES ('4', 'E005', 'P005', 'Data Scientist', '180');
INSERT INTO `hackathon`.`assignment` (`assignment_id`, `emp_id`, `project_id`, `role`, `hours_worked`) 
VALUES ('5', 'E004', 'P004', 'Content Creator', '50');