create database Empolyee;
use empolyee;
CREATE TABLE Employee (
EmployeeId INT PRIMARY KEY,
FullName VARCHAR(45) NOT NULL,
Department VARCHAR(45) NOT NULL,
Salary float NOT NULL,
Gender VARCHAR(45) NOT NULL,
Age INT NOT NULL
);

INSERT INTO Employee values
-- (1001,"John Doe","IT",35000,"Male",25,'thane','Mr')
(1002,'Mary Smith', 'HR', 45000, 'Female', 27,'thane','Mr'),
(1003,'James Brown', 'Finance', 50000, 'Male', 28,'thane','Mr'),
(1004,'Mike Walker', 'Finance', 50000, 'Male', 28,'thane','Mr'),
(1005,'Linda Jones', 'HR', 75000, 'Female', 26,'thane','Mr'),
(1006,'Anurag Mohanty', 'IT', 35000, 'Male', 25,'thane','Mr'),
(1007,'Priyanka Dewangan', 'HR', 45000, 'Female', 27,'thane','Mr'),
(1008, 'Sambit Mohanty', 'IT', 50000, 'Male', 28,'thane','Mr'),
(1009, 'Pranaya Kumar', 'IT', 50000, 'Male', 28,'thane','Mr'),
(1010, 'Hina Sharma', 'HR', 75000, 'Female', 26,'thane','Mr');

describe employee;
show tables;

CREATE TABLE Projects (
ProjectId INT PRIMARY KEY AUTO_INCREMENT,
ProjectName VARCHAR(200) NOT NULL,
EmployeeId INT,
StartDate DATETIME,
EndDate DATETIME
);
INSERT INTO Projects VALUES
(1,'Develop Ecommerse Website from scratch', 1003, NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY)),
(2,'WordPress Website for our company', 1002, NOW(), DATE_ADD(NOW(), INTERVAL 45 DAY)),
(3,'Manage our Company Servers', 1007, NOW(), DATE_ADD(NOW(), INTERVAL 45 DAY)),
(4,'Hosting account is not working', 1009, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY)),
(5,'MySQL database from my desktop application', 1010, NOW(), DATE_ADD(NOW(), INTERVAL 15 DAY)),
(6,'Develop new WordPress plugin for my business website', NULL, NOW(), DATE_ADD(NOW(),
INTERVAL 10 DAY)),
(7,'Migrate web application and database to new server', NULL, NOW(), DATE_ADD(NOW(), INTERVAL 5
DAY)),
(8,'Android Application development', 1004, NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY)),
(9,'Hosting account is not working', 1001, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY)),
(10,'MySQL database from my desktop application', 1008, NOW(), DATE_ADD(NOW(), INTERVAL 15
DAY)),
(11,'Develop new WordPress plugin for my business website', NULL, NOW(), DATE_ADD(NOW(),
INTERVAL 10 DAY));
CREATE TABLE Address
(
AddressId INT PRIMARY KEY AUTO_INCREMENT,
EmployeeId INT,
Country VARCHAR(50),
State VARCHAR(50),
City VARCHAR(50)
);
INSERT INTO Address (EmployeeId, Country, State, City) Values (1001, 'India', 'Odisha', 'BBSR');
INSERT INTO Address (EmployeeId, Country, State, City) Values (1002, 'India', 'Maharashtra', 'Mumbai');
INSERT INTO Address (EmployeeId, Country, State, City) Values (1003, 'India', 'Maharashtra', 'Pune');
INSERT INTO Address (EmployeeId, Country, State, City) Values (1004, 'India', 'Odisha', 'Cuttack');
INSERT INTO Address (EmployeeId, Country, State, City) Values (1005, 'India', 'Maharashtra', 'Nagpur');
INSERT INTO Address (EmployeeId, Country, State, City) Values (1006, 'India', 'Odisha', 'Cuttack');
select * from Employee;
select * from Projects;
select * from Address;

desc Employee;
desc Projects;
desc Address;			

alter table employee add location varchar(50);
alter table employee add Title varchar(5) after employeeid;
alter table employee add serial_no int first;
alter table employee
drop Title,
drop serial_no;

desc employee;
alter table employee modify fullname varchar(55) unique;
alter table employee  change column Department DEPT varchar(50);

alter table employee change  column employeeid emp int(50); 

update employee set location = "Thane"; 

truncate table projects;

INSERT INTO Projects VALUES
(1,'Develop Ecommerse Website from scratch', 1003, NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY)),
(2,'WordPress Website for our company', 1002, NOW(), DATE_ADD(NOW(), INTERVAL 45 DAY)),
(3,'Manage our Company Servers', 1007, NOW(), DATE_ADD(NOW(), INTERVAL 45 DAY)),
(4,'Hosting account is not working', 1009, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY)),
(5,'MySQL database from my desktop application', 1010, NOW(), DATE_ADD(NOW(), INTERVAL 15 DAY)),
(6,'Develop new WordPress plugin for my business website', NULL, NOW(), DATE_ADD(NOW(), INTERVAL 10 DAY)),
(7,'Migrate web application and database to new server', NULL, NOW(), DATE_ADD(NOW(), INTERVAL 5 DAY)),
(8,'Android Application development', 1004, NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY)),
(9,'Hosting account is not working', 1001, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY)),
(10,'MySQL database from my desktop application', 1008, NOW(), DATE_ADD(NOW(), INTERVAL 15 DAY)),
(11,'Develop new WordPress plugin for my business website', NULL, NOW(), DATE_ADD(NOW(), INTERVAL 10 DAY));

alter table employee add title varchar(4);
update employee set title ="Mr";

update employee set title ="Mrs" where gender ="Female";

update employee set Salary ="55000" where fullname ="mary saith";

show table status;
 
 delete from emp where Emp ="1010";
 select * from employee order by  fullname desc;
  select * from employee limit 2,5;
    select * from employee limit 5 offset 2;
      select * from employee where emp % 2 = 0;
        select * from employee where salary >50000;
        select fullname,salary, (salary*0.05) as bonus from employee;
        select max(salary)from employee;
          select min(salary)from employee;
            select avg(salary)from employee;
		select sum(salary)from employee;
        select * from employee where emp %3=1;
        
        select * from projects;
        select * from projects where employeeid is null;
        select * from projects where employeeid is not null;
        -- group by --
        select dept,count(dept) from employee group by dept;
          select dept,count(*) from employee group by dept;
		  select gender,count(*) from employee group by gender;
          select gender,sum(salary) from employee group by gender;
select dept ,truncate (avg(age),0) from employee group by dept;       
select truncate(123.45676543,-2);

use empolyee;
show tables;
select distinct DEPT, Gender from employee;
select distinct Gender from employee;
select distinct age from employee;
select * from employee where age not in (23,28);
select * from employee where age in (23,28);

-- between operator command --

select * from employee where salary between 40000 and 60000;
select * from employee where emp in (1004,1007,1003,1010);

-- show me all the records of employees , whose age is from 25 to 28 --

select * from employee where age between 25 and 28;
select * from employee;

-- like operator --
 select * from employee where fullname like "A%";
 select * from employee where fullname like "%Y";
 select * from employee where fullname like "%I%";
 select * from  employee where fullname like "_i%";
  select * from  employee where fullname like "__u%";
select * from  employee where fullname like "%n__";
select * from employee where fullname not like "p%";
select * from employee;
select * from projects;

-- null operator --
select *  from projects where employeeid is null;
select * from projects where projectname is not null;
select * from projects where employeeid is not null; 

-- group command --
select * from employee;
select DEPT, count(*)  from employee group by DEPT;
select DEPT, count(*) from employee group by DEPT having count(*)>3;
select DEPT, count(*) from employee group by DEPT having count(*)>2;
select gender, sum(salary) from employee
group by gender;

select * from address;
select city, count(*) from address group by city;
select state, count(*) from address group by state;
select city, count(*) from address group by city having count(*);

select * from projects;
select DATEdIFF(enddate,startdate) as Duration From projects;
select DATEdIFF(enddate,startdate) as Duration, count(*) from projects group by datediff(enddate,startdate);
select DATEdIFF(enddate,startdate) as Duration From projects group by datediff(enddate, startdate) having count(*)>=2;
select DATEdIFF(enddate,startdate) as Duration From projects where employeeid>1004 group by datediff(enddate, startdate) having count(*)>=2;

-- primary key --

create database voter;
 use voter;
 create table Voter_list 
 (Voter_ID int,
 Names Varchar(30),
 Age int check(Age>=18));
 desc Voter_list;
 select * from Voter_list;
 Insert into Voter_list values
 (20067,"Anuja Patil",18);
 delete from voter_list limit 1;
 
 create table voter_list_2
 (Voter_ID int,
 Names Varchar(30),
 Age int check(Age>=18),
 email_id varchar(30) default "DUMMY@gmail.com");

 Insert into Voter_list_2 values
 (20067,"Anuja Patil",18, "Anuja@gmail.com"),
 (20068, "Kamlesh Joshi" ,44 , default);
 select * from voter_list_2;
 
-- string function on SQL -- 
select *, concat(fullname,"_",Emp) as Specific_code From Employee;
select concat("Good","Morning") as Remarks;

select fullname, lower(fullname) From employee;
select fullname, upper(fullname) from Employee;

select fullname, replace(fullname, "Mohanty","KulKarni") as New_Name from Employee;
Select * from employee;
update employee set fullname = "Sambit Kulkarni" where Emp =1008;
update employee set fullname = "Anurag Kulkarni" where emp = 1006;

select substring("mary smith",2,3);
select fullname, substr( fullname,2,3) as particall,
length(substring(fullname,2,3)) as length from employee;

-- ltrim (left side trim) Rtirm (Right side trim)-- 

 -- Reverse() --
 use empolyee;
 select fullname,reverse(fullname) from Employee;
 select reverse("Amit");
 -- it returm=n us the unsigned number --
 select abs(-454545);
 select abs(+454545);

 select datediff(enddate,Startdate) as duration from projects;
  select abs((enddate,Startdate)) as duration from projects;
  -- return remainder value --
 select mod(12,5);
 select mod(12,7);
 -- floor return the floor values means lower value --
 select floor(14.7);
 -- ceil return the highest value mentioned value --
 select ceil(15.6);
 
 truncate table employee;
 SELECT TRUNCATE(14.56879878, 2); 
 select truncate(1456.466879878,-1);
 
 select exp(2);
 select power(5,2);
 select pow(2.4,5);
 select sqrt(169);
 -- show dates, times --
 select current_date();
 select now();
 select sysdate();
 select last_day(now());
 select last_day("2026-02-25");
 -- date format --
 select date_format(now(),"%b");
  select date_format(now(),"%M");
  select date_format(now(),"%Y");
 select date_format(now(),"%y"); 
  select date_format(now(),"%a");
   select date_format(now(),"%a %b");
    select date_format(now(),"%a %d-%b");
select date_format(now(),"%j");
 select date_format("2007-11-25","%D-%M %Y, %W") as date;

 
 -- aggregate function --
 select avg(salary) from employee where dept = "IT";
 select count(gender) from employee;
 select max(salary) from employee where gender = "Male";
 
 -- join -- inner, left, right -- 
 
 use empolyee;
 show tables;
 select employee.EMP, fullname,city from
 employee
 left join
 address
 on employee.emp = address.employeeid;
 
 select projects.employeeid,projectname,state from
 projects
 left join
 address
 on projects.employeeid = address.employeeid;
 
 select employee.EMP,fullname,city from
 employee
 inner join
 address
 on employee.emp = address.employeeid;
 
 select employee.EMP,fullname,city from
 address
 right join
 employee
 on employee.emp = address.employeeid;
 
 select employee.EMP,fullname,projectname, datediff(enddate,startdate) as duration from
 projects7dd
 left join
 employee
 on employee.EMP = projects.employeeid;
 
 select  fullname,projectname, state from
 employee as e
 left join 
 projects as p
 on e.emp = p.employeeid
 left join
 address as A
 on a.employeeid = e.emp;
 
 select employee.EMP, fullname,city from
 address
 right join
 employee
 on employee.emp =  address.employeeid;
 
 -- sub queires --
 
 use empolyee;
 select dept from employee where emp = 1001;
 select fullname , dept from employee where dept="IT";
 
 select fullname ,  dept from employee
 where dept= ( select dept from employee where emp =1001);
 
 select fullname,age, dept from employee
 where dept= ( select dept from employee where emp =1003);
 
 select fullname,age, dept from employee
 where age =( select dept from employee where emp =1003);
 
 select projectname, datediff(enddate,startdate) as duration from projects
 where datediff(enddate,startdate)=
 (select datediff(enddate,startdate) from projects where employeeid = 1004);
 
 select max(salary) from employee;
 
select max(salary) from employee
where salary < (select max(salary) from employee);

-- SUB QUERY WITH IN FUNCTION --
use empolyee;
select * from employee; 

select fullname, salary from employee
where salary in (select salary from employee where
                 fullname = "Mary Smith"
			      or
                 fullname = "James Brown")
and fullname not in ("Mary Smith","James Brown");

-- Any Function -- 

select * from employee 
where 
age < any (select age from employee where fullname in ("Anurag Monhanty","Mary Smith"));

select * from employee
where 
age <(select age from employee where fullname ="Anurag Kulkarni")
or
age <(select age from employee where fullname ="Mary Smith");

 select * from employee;
 
 alter table employee modify dept varchar(50);
 create view my_join as
 select E.emp,fullname,projectname
 from employee as E
 left join
 projects as P
 on E.emp = P.EmployeeID; 
 
 select * from my_join;
 use empolyee;
-- case-- 
select emp,fullname,
case
when age>26 then "senior"
else "junior"
end as Seniority
from employee;
select * from employee;

select emp,fullname,
case
when salary<=60000 then "Under Paid"
else "Highly Paid"
end as Salary_Remarks
from employee;


select * from employee;
 
 -- increase the salary dept wise --
 update employee
 set salary = case dept
 when "IT" then  salary + (salary*0.5)
 when "HR" then  salary + (salary*0.4)
 else salary + (salary*0.3)
 end;
 
update employee set salary = 50000
where dept = "IT";

update employee set salary = 60000
where dept = "HR";

update employee set salary = 40000
where dept = "Finance";

-- create datadase --
create database company_1;
use company_1;
 CREATE TABLE Employee (
    ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Age INT
);
CREATE TABLE projects (
    Project_ID INT PRIMARY KEY,
    Project_Name VARCHAR(100) NOT NULL,
    Employee_ID INT,
FOREIGN KEY (Employee_ID) 
REFERENCES Employee(ID) 
ON UPDATE CASCADE 
ON DELETE CASCADE );

insert into employee values
(101, "Affan Khan", 22),
(102, "Sujal Chavan", 22);

insert into projects ( Project_ID, Project_Name, Employee_ID) values
(1, 'Website Redesign', 101),
(2, 'Cloud Rigration', 101),
(3, 'Moblie App', 102);

select * from projects;
select * from employee ;

desc projects;
update employee 
set id = 200
where id = 101;

select
emp,fullname,dept,age,salary,
lag ( salary, 2) over (order by emp) as 1st_youngers_sal,
(salary - lag(salary, 2) over (order by emp)) as difference
from employee;

select
emp,fullname,dept,age,salary,
avg(age) over (partition by gender) as avg_age
from employee


 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 