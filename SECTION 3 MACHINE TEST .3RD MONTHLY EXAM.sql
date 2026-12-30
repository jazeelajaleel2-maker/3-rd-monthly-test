use[monthly test];

CREATE TABLE DEPARTMENT(
departmentid int primary key,
departmentname varchar(30)
);

insert into department values
(1,'it'),
(2,'hr'),
(3,'sales');

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    City VARCHAR(30),
    JoinDate DATE
);

INSERT INTO Employee VALUES
(1,'Asha',1,35000,'Kochi','2024-01-15'),
(2,'Binu',2,28000,'Calicut','2023-06-10'),
(3,'Charan',1,42000,'Kochi','2022-11-01'),
(4,'Diya',3,30000,'Thrissur','2024-03-20'),
(5,'Eshan',3,38000,'Calicut','2021-08-05'),
(6,'Farah',2,32000,'Kochi','2025-02-12');

SELECT * FROM Employee;
SELECT * FROM DEPARTMENT;

1)
select * from Employee;

2)
select * from Employee where salary >30000;

3)
select * from employee where city ='kochi' order by salary desc;

4)
select departmentid,count(*) as totalemployees from Employee group by DepartmentID;

5)
select departmentid,avg(salary)as averagesalary from Employee group by DepartmentID

6)

select e.employeename,d.departmentname,e.salary from Employee E
inner join DEPARTMENT D ON E.DepartmentID=d.departmentid;

7)
select max(salary) as highestsalary,
min(salary) as lowestsalary
from employee;




CREATE TABLE CUSTOMER@(
customerid int primary key,
customername varchar(50),
city varchar(30)
);

INSERT INTO Customer@ VALUES
(1,'Nila','Kochi'),
(2,'Arun','Calicut'),
(3,'Sara','Kochi'),
(4,'Vivek','Kannur');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    Status VARCHAR(20)
);

INSERT INTO Orders VALUES
(201,1,'2025-01-10',4500,'Delivered'),
(202,2,'2025-01-12',2500,'Pending'),
(203,1,'2025-02-05',3200,'Delivered'),
(204,3,'2025-02-11',7000,'Cancelled'),
(205,4,'2025-03-01',1800,'Delivered'),
(206,2,'2025-03-08',5200,'Delivered');

SELECT * FROM Orders;
SELECT * FROM CUSTOMER@;


1)
select * from [dbo].[Orders] where status ='delivered';

2)
select * from Orders where amount between 2000 and 5000;


3)
select
C.customername,
O.OrderID,
O.orderdate,
O.amount,
O.status
from customer@ C INNER JOIN Orders O ON C.customerID=O.customerid;

4)
select
C.customername,sum(o.Amount)as totalamount
from customer@ C INNER JOIN Orders O ON C.customerID=O.customerid group by c.customername;

5)
select status,count(*) as totalorders from Orders group by status;

6)

select
C.customername,c.customerid
from customer@ C left JOIN Orders O ON C.customerID=O.customerid where O.OrderID IS NULL;

7)

SELECT TOP 1 C.Customername,sum(O.amount) AS totalamount
from CUSTOMER@ C inner join Orders O ON C.Customerid=
O.CustomerID group by C.customerid,C.Customername order by totalamount desc;



