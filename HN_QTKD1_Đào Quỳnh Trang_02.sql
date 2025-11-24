create database ProjectManagement;
use ProjectManagement;

create table employees(
employee_id varchar (10) primary key,
full_name varchar (100) not null, 
hiredate date,
salary decimal (10,2) default 5000,
department enum ('IT', 'KeToan', 'NhanSu')
);
 
 
create table project(
project_id varchar (10) primary key,
project_name varchar (100) not null, 
budget decimal (15,2)
);


create table assignment(
employee_id varchar (10),
foreign key (employee_id) references employees (employee_id),
project_id varchar (10),
foreign key (project_id) references project (project_id),
WorkedHours int not null,
primary key (employee_id, project_id)
);

insert into employees(employee_id, full_name, hiredate,salary,department ) values
('NV01', 'Nguyen Tuan Anh', '2022-01-10', 1500.00, 'IT'),
('NV02', 'Tran Thi Mai', '2021-05-20', 1200.00, 'KeToan'),
('NV03', 'Le Van Hung', '2023-03-15', 1400.00, 'IT'),
('NV04', 'Pham Minh Tuan', '2020-11-02', 1600.00, 'NhanSu'),
('NV05', 'Hoang Thi Lan', '2022-08-01', 1300.00, 'IT');

insert into project( project_id, project_name,budget) values
('DA01', 'Website Ban Hang', 50000.00),
('DA02', 'Phan Mem Noi Bo', 30000.00),
('DA03', 'Tuyen Dung Tai Nang', 10000.00);

insert into assignment (employee_id,project_id,WorkedHours) values 
('NV01', 'DA01', 100),
('NV01', 'DA02', 50),
('NV02', 'DA02', 80),
('NV03', 'DA01', 120),
('NV03', 'DA03', 30),
('NV04', 'DA03', 60),
('NV05', 'DA01', 90);

-- câu 3: cập nhật dữ liệu 
-- 1. tăng ngân sách (budget) của dự án có mã 'Da01' thêm 5000
update project
set budget = budget + 5000
where project_id = 'DA01';

-- 2. cập nhật số giờ làm (Workedhours) của nhân viên 'NV01' tại dự án 'DA02' thành 60
update assignment
set WorkedHours = 60
where employee_id = 'NV01' and project_id = 'DA02';

-- 3. Xoá bản ghi phân công của nhân viên 'NV03' khỏi dự án 'DA03'
 delete from assignment
where employee_id = 'NV03' and project_id = 'DA03';

-- câu 4 : truy vấn cơ bản 
-- 1. Lấy danh sách nhân viên gồm (employee_id,full_name, salary) thuộc phòng ban IT
select employee_id, full_name, salary
from employees
where department = 'IT';

-- 2. Lấy danh sách các dự án gồm ( project_id_, project_name ) có ngân sách lớn hơn hoặc bằng 40000
select project_id, project_name
from project
where budget >= 40000;

-- 3. Lấy danh sách phân công ( employee_id, Workedhours) có mã là 'DA01'
select employee_id, Workedhours
from assignment
where project_id = 'DA01';

-- 4. Tìm kiếm các nhân viên có tên chứa chữ "Tuan".
select full_name
from employees
where full_name like '%tuan%';

-- 5. Lấy danh sách lương của nhân viên (employee_id,full_name,department,salary) theo thứ tự giảm dần
select employee_id, full_name, department, salary
from employees
order by salary DESC;

-- 6. Lấy ra thông tin của 3 nhân viên đầu tiên trong bảng nhân viên có lương thấp nhất.
select employee_id, full_name, salary
from employees
order by salary asc
limit 3;

-- câu 5 : truy vấn nâng cao
-- 1. Tính tổng số lương mà công ty phải trả cho mỗi phòng ban. Hiển thị: Department, TotalSalary.
select department, sum(salary) as TotalSalary
from employees
group by department;

-- 2. Tính số giờ làm trung bình của các nhân viên trong từng dự án. Hiển thị: ProjectId, AverageWorkedHours.
select project_id, avg(WorkedHours) as AverageWorkedHours
from assignment
group by project_id;
 
-- 3. Tìm những dự án (project_id, project_name) có ít nhất 2 nhân viên tham gia
select p.project_id, p.project_name
from project p
join assignment a on p.project_id = a.project_id
group by p.project_id, p.project_name
having count(a.employee_id) >= 2;





