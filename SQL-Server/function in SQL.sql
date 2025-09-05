use ragnarok

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Salary INT
);

INSERT INTO Employees (EmpID, Name, Salary) VALUES
(1, 'Alice', 40000),
(2, 'Bob', 50000),
(3, 'Charlie', 60000);

CREATE TABLE NewEmployees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Salary INT
);

INSERT INTO NewEmployees (EmpID, Name, Salary) VALUES
(2, 'Bob', 55000),      
(3, 'Charlie', 60000),   
(4, 'David', 45000);  

select * from Employees;
select * from NewEmployees;

merge into employees as doop using newemployees as og on doop.empid=og.empid 
when matched then update set doop.salary=og.salary 
when not matched by target then insert (empid,name,salary) values (og.empid,og.name,og.salary)
when not matched by source then delete ;

CREATE TABLE Sales (
    Region VARCHAR(20),
    Product VARCHAR(20),
    Amount INT
);

INSERT INTO Sales (Region, Product, Amount) VALUES
('North', 'Laptop', 1000),
('North', 'Mobile', 800),
('South', 'Laptop', 1200),
('South', 'Mobile', 700),
('East',  'Laptop', 900),
('East',  'Mobile', 600);

select * from  sales

select Region,product,sum(amount) as total from sales group by Region,Product;

select Region,product,sum(amount) as total from sales group by grouping sets (
(region,product),(region),(product),());

select Region,product,sum(amount) as total from sales group by cube (Region,Product);

CREATE TABLE vaathi (
    EmpID INT,
    Name VARCHAR(50),
    Phone VARCHAR(20),
    Mobile VARCHAR(20),
    Email VARCHAR(50)
);

INSERT INTO vaathi VALUES
(1, 'Alice', NULL, '9999999999', 'alice@example.com'),
(2, 'Bob', '1234567890', NULL, 'bob@example.com'),
(3, 'Charlie', NULL, NULL, 'charlie@example.com'),
(4, 'David', NULL, NULL, NULL);

select * from vaathi

select empid,name,coalesce(phone,mobile,email,'no contact') as preferedcontact from vaathi

CREATE TABLE worker (
    EmpID INT,
    Name VARCHAR(50),
    Salary INT
);

INSERT INTO worker VALUES
(1, 'Alice', 9000),
(2, 'Bob', 25000),
(3, 'Charlie', 40000),
(4, 'David', 60000),
(5, 'Eve', 80000);

select * from worker

select empid,name,salary,
case when salary<10000 then 'low'
when salary between 10001 and 60000 then 'medium'
when salary between 60001 and 70000 then 'high'
 end as salarycategory from worker

SELECT Name, Salary,
        NTILE(5) OVER (ORDER BY salary desc ) AS RowNum
FROM worker;


insert into worker values(6,'harsha',80000);

CREATE FUNCTION dbo.GetSquare (@Number INT)
RETURNS INT
AS
BEGIN
    RETURN @Number * @Number;
END;

SELECT dbo.GetSquare(7) AS Result;





