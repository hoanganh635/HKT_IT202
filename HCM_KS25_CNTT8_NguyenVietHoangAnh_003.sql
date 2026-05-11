CREATE DATABASE Company_data ;
USE Company_data ;

CREATE TABLE Department (
department_id VARCHAR(10) PRIMARY KEY,
department_name VARCHAR(100) UNIQUE NOT NULL,
location VARCHAR(255) NOT NULL ); 

CREATE TABLE Employee (
	employee_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    department_id VARCHAR(10), 
    CONSTRAINT
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Project (
	project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(150) NOT NULL,
    budget DECIMAL(15,2) NOT NULL,
    project_status VARCHAR(50) DEFAULT 'ACTIVE'
);

CREATE TABLE Assignment (
	assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id VARCHAR(10) NOT NULL ,
    project_id INT NOT NULL,
    Ass_role VARCHAR(50) ,
    bonus_amount DECIMAL(10,2),
    CONSTRAINT
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id),
    FOREIGN KEY (project_id) REFERENCES Project(project_id)
);

INSERT INTO Department
VALUES ('D001','Information Technology','Floor 4,Building A'),
('D002','Human Resources','Floor 2,Building B'),
('D003','FInance & Accounting','Floor 3,Building A'),
('D004','Maketing & Sales','Floor 5,Building C'),
('D005','Reseach & Deverlopment','Floor 6,Building D');

INSERT INTO Employee 
VALUE ('E001','Nguyen Minh Anh','anh.nm@company.com','0912345678','2022-01-15','D001'),
('E002','Tran Thi Thanh','thanh.tt.nm@company.com','0923456789','2021-05-20','D002'),
('E003','Pham Hoang Nam','nam.ph@company.com','09134567890','2023-03-10','D001'),
('E004','Le Thu Thao','thao.lt@company.com','0923458889','2020-11-25','D003'),
('E005','Vu Duc Cuong','cuong.vd@company.com','0912366678','2024-02-01','D005');

INSERT INTO Project 
VALUE (1,'ERP System Uppgrade',500000.00,'ACTIVE'),
(2,'Mobile App Launch',250000.00,'PENDING'),
(3,'Annual Financial Audit',100000.00,'COMPLETED'),
(4,'Market Expansion',800000.00,'ACTIVE'),
(5,'AI Reseach pilot',150000.00,'PENDING');

INSERT INTO Assignment
VALUES (1,'E001',1,'Manager','2000.00'),
(2,'E003',1,'Developer','1700.00'),
(3,'E002',4,'Developer','1500.00'),
(4,'E004',3,'Tester','1300.00'),
(5,'E001',5,'Tester','1000.00');

UPDATE Department  
SET location = 'Lanmark Tower, HCM City'
WHERE department_id = 'D003';

UPDATE Project 
SET budget = budget * 1.2 ,
	project_status = 'ACTIVE'
WHERE project_id = 1;

-- phần 2

SELECT project_id , project_name
FROM Project
WHERE budget > 300000 AND project_status = 'ACTIVE'; 
 
SELECT full_name,email,phone_number
FROM Employee
WHERE full_name LIKE '%Anh%'; 

SELECT employee_id,full_name,hire_date
FROM Employee
ORDER BY hire_date DESC;

SELECT employee_id,full_name,hire_date
FROM Employee
ORDER BY hire_date ASC
LIMIT 3;

SELECT employee_id,full_name
FROM Employee
lIMIT 2,2;

-- Phẩn 3
SELECT em.employee_id,em.full_name, de.Department_name
FROM Employee em
JOIN Department de
ON em.department_id = de.department_id;

SELECT de.Department_name,em.Employee_id 
FROM Department de
LEFT JOIN Employee em
ON em.department_id = de.department_id ;

SELECT project_status, sum(budget) AS 'tong ngan sach' 
FROM Project
GROUP BY project_status;

SELECT p.project_id, p.project_name, p.budget
FROM Project p
WHERE budget > (SELECT AVG(budget) AS 'tb budget' FROM project);

