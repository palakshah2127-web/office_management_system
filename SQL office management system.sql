create database Office_management_system;
use Office_management_system


create table Location
(
Location_id int,
city varchar(50),
country varchar(50),
state varchar (50),
pincode varchar(10),

PRIMARY KEY(Location_id)
);




create table Branches
(
branch_id int,
branch_name varchar(50),
address varchar (50),
location_id int,

PRIMARY KEY (branch_id),
FOREIGN KEY(Location_id) references Location
);



create table Department
(
dept_id int,
dept_name varchar(50),
manager_name varchar(50),
branch_id int,

PRIMARY KEY(dept_id),
FOREIGN KEY(branch_id) references Branches
);



create table Employees
(
emp_id int,
emp_name varchar(50),
email_id varchar(50),
job_title varchar(50),
salary decimal(10,2),
dept_id int,
PRIMARY KEY (emp_id),
FOREIGN KEY (dept_id) REFERENCES Department
);


select * from Location
select * from Branches
select * from Department
select * from Employees



-- insert

insert into Location values(1,'Mumbai','Maharashtra','India',400001)
insert into Location values(2,'Pune','Maharashtra','India',411001)
insert into Location values(3,'Nashik','Maharashtra','India',422001)
insert into Location values(4,'Bengaluru','Karanataka','India',560001)
insert into Location values(5,'Jaipur','Rajasthan','India',302001)
insert into Location values(6,'Hyderabad','Telangana','India',500001)
insert into Location values(7,'Kolkata','West Bengal','India',700001)
insert into Location values(8,'Chennai','Tamil Nadu','India',600001)
insert into Location values(9,'Ahemdabad','Gujurat','India',380001)
insert into Location values(10,'New Delhi','Delhi','India',110001)


insert into Branches values(101,'Mumbai Head Office','Nariman Point',1)
insert into Branches values(102,'Pune Branch','Shivajinagar',2)
insert into Branches values(103,'Nashik Branch','College Road',3)
insert into Branches values(104,'Bengaluru Branch','MG Road',4)
insert into Branches values(105,'Jaipur Branch','MI Road',5)
insert into Branches values(106,'Hyderabad Branch','Banjara Hills',6)
insert into Branches values(107,'Kolkata Branch','Park Street',7)
insert into Branches values(108,'Chennai Branch','Anna Salai',8)
insert into Branches values(109,'Ahmedabad Branch','CG Road',9)
insert into Branches values(110,'Delhi Branch','Connaught Place',10)


insert into Department values(1,'Human Resources','Anita Desai',101)
insert into Department values(2,'Finance','Rohan Mehta',101)
insert into Department values(3,'IT','Sneha Kulkarni',102)
insert into Department values(4,'Sales','Vikram Joshi',103)
insert into Department values(5,'IT','Karan Rao',104)
insert into Department values(6,'Marketing','Aarti Sharma',105)
insert into Department values(7,'Operations','Srinivas Reddy',106)
insert into Department values(8,'Customer Support','Subhash Banerjee',107)
insert into Department values(9,'Administration','Lakshmi Iyer',108)
insert into Department values(10,'Sales','Hardik Patel',109)
insert into Department values(11,'Finance','Manish Gupta',110)


insert into Employees values(1001,'Anita Desai','anita@office.com','HR Manager',70000.00,1)
insert into Employees values(1002,'Meera Shah','meera@office.com','HR Executive',35000.00,1)
insert into Employees values(1003,'Rohan Mehta','rohan@office.com','Finance Manager',75000.00,2)
insert into Employees values(1004,'Pooja Nair','pooja@office.com','Accountant',40000.00,2)
insert into Employees values(1005,'Sneha Kulkarni','sneha@office.com','IT Manager',80000.00,3)
insert into Employees values(1006,'Rahul Patil','rahul@office.com','Software Developer',55000.00,3)
insert into Employees values(1007,'Vikram Joshi','vikram@office.com','Sales Manager',65000.00,4)
insert into Employees values(1008,'Neha Pawar','neha@office.com','Sales Associate',30000.00,4)
insert into Employees values(1009,'Karan Rao','karan@office.com','IT Manager',78000.00,5)
insert into Employees values(1010,'Divya Iyer','divya@office.com','Software Developer',52000.00,5)
insert into Employees values(1011,'Aarti Sharma','aarti@office.com','Marketing Manager',68000.00,6)
insert into Employees values(1012,'Kunal Verma','kunal@office.com','Marketing Executive',36000.00,6)
insert into Employees values(1013,'Srinivas Reddy','srinivas@office.com','Operations Manager',72000.00,7)
insert into Employees values(1014,'Harini Rao','harini@office.com','Operations Analyst',45000.00,7)
insert into Employees values(1015,'Subhash Banerjee','subhash@office.com','Support Manager',62000.00,8)
insert into Employees values(1016,'Riya Das','riya@office.com','Support Executive',28000.00,8)
insert into Employees values(1017,'Lakshmi Iyer','lakshmi@office.com','Admin Manager',60000.00,9)
insert into Employees values(1018,'Arjun Menon','arjun@office.com','Office Clerk',26000.00,9)
insert into Employees values(1019,'Hardik Patel','hardik@office.com','Sales Manager',66000.00,10)
insert into Employees values(1020,'Isha Trivedi','isha@office.com','Sales Associate',31000.00,10)
insert into Employees values(1021,'Manish Gupta','manish@office.com','Finance Manager',74000.00,11)
insert into Employees values(1022,'Kavita Singh','kavita@office.com','Accountant',41000.00,11)




-- update
update Location set country = state, state = country

-- delete
delete from Employees where salary<=30000



-- view selected rows
select * from Employees where salary>=50000
select * from Employees where salary<=65000
select * from Employees where emp_name in ('Pooja Nair','Neha pawar','Riya Das','Arjun Menon')
select * from Employees where emp_name like '%a'
select * from Employees where emp_name like 'a%'
select * from Employees where job_title like 'Finance Manager'

-- order by 
select * from Employees order by emp_id
select * from Department order by dept_name
Select * from Branches order by branch_name
select * from Location order by city


--aggregate function
select SUM(salary) ' Total pay' from Employees
select MAX(salary) ' Max pay' from Employees
select MIN(salary) ' MIN pay' from Employees
select AVG(salary) ' Average pay ' from Employees
select COUNT(salary) ' Records in pay ' from Employees


--group by 
select SUM(salary) 'Total pay' , emp_name from Employees group by emp_name

--Having 
select SUM(salary) 'Total pay' , emp_id from Employees group by emp_id having emp_id >=1001

--string Function
select UPPER(emp_name)'Employee name' from Employees
select lower(emp_name)'Employee name' from Employees
select rtrim(emp_name)'Employee name' from Employees
select ltrim(emp_name)'Employee name' from Employees
select substring(emp_name , 1,3)'Employee name' from Employees
select replace(emp_name ,'a','@')'Employee name' from Employees

--date function
select GETDATE()
select DATENAME (D,GETDATE())
select DATENAME (m,getdate())
select DATENAME(yy,getdate())
select DATEPART(D,getdate())
select DATEPART(m,getdate())
select DATEPART(yy,getdate())
select DATEDIFF (D,'2008-12-21' ,getdate())
select DATEDIFF (m,'2008-12-21' ,getdate())
select DATEDIFF(yy,'2008-12-21' ,getdate())
select DATEADD (d,100,getdate())
select DATEADD(M,100,GETDATE())
select DATEADD (yy,100,getdate())



-- create view
create view V2  as
select
   e.emp_name,
   d.dept_name,
   b.branch_name,
   l.city,
   e.salary
from Employees e
join Department d on e.dept_id = d.dept_id
join Branches b on d.branch_id = b.branch_id
join Location l on b.location_id = l.location_id

select * from V2
