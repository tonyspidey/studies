--create database
--Database - Collection of tables
--DDL STATEMENTS - Create,Alter,Drop,Truncate
create database Batch36;

--use the current database
use Batch36;

--drop database
drop database Batch36;

--Rename database
alter database Batch36 Modify Name=Batch36Interns;

--create table
CREATE TABLE Trainees
(
    ID int NOT NULL,
    Name varchar(25) NOT NULL,
    Designation varchar(25),
    Age int
);

CREATE TABLE Demo
(
ID int,
Name varchar(25)
);

drop table Demo;

--DQL - Select
--select
select * from Trainees;

--primary key CONSTRAINT pk_ID PRIMARY KEY(ID) user defined name we ll see in the upcoming sessions

--DML - insert,update,delete
--insert values into the table
insert into Trainees values(1,'Aditya','Intern',21);
insert into Trainees values(2,'Harsha','Intern',21);
insert into Trainees values(3,'Oviya','Intern',21);

--to change datatype
--DDL - Alter column of the table
ALTER TABLE Trainees 
alter column name varchar(100) not null;

--add colum
ALTER TABLE Trainees
ADD mobile int;

ALTER TABLE Trainees
ADD age int;

insert into Trainees values(4,'John Doe','Intern',21,24562);

--drop column
ALTER TABLE Trainees
drop column age;

select * from Trainees;
insert into Trainees values(5,'Jane Doe','Intern',24562);

--DML - update
	UPDATE Trainees
	SET age=21;

	UPDATE Trainees
	SET age=22 where id=4;

	UPDATE Trainees
	SET mobile=54879;

	UPDATE Trainees
	SET mobile=12345 where ID=1;
	UPDATE Trainees
	SET mobile=54321 where ID=2;

--DML - delete 
	delete from Trainees;
	delete from Trainees where ID=4;

	insert into Trainees values(1,'Aditya','Intern',123);
	insert into Trainees values(2,'Harsha','Intern',456);
	insert into Trainees values(3,'Oviya','Intern',789);
	insert into Trainees values(4,'John Doe','Intern',24562);

--copy table
	SELECT * INTO T36 FROM Trainees;
	select * from Trainees;
	select * from T36;  

--Truncate table
	TRUNCATE TABLE Trainees; 

--drop table
	drop table T36;

--create schema (default schema dbo)
/*
A schema is a collection of database objects including 
tables, views, triggers, stored procedures, indexes, etc.*/

	create schema cgvak

--create table with schema
	CREATE TABLE cgvak.Employees
	(
		ID int NOT NULL,
		Name varchar(10) NOT NULL,
		Designation varchar(255),
		Age int
	);

--drop table

	drop table cgvak.Employees;

--drop schema
	DROP SCHEMA IF EXISTS cgvak;

--Select 
	select * from Trainees;
	select id,name from Trainees;

	create table cgvak.Emp
	(
	empid int not null,
	empname varchar(50) not null,
	designation varchar(50) not null,
	mobile bigint not null,
	constraint pk_empid primary key(empid)
	);

	insert into cgvak.Emp values(1,'Nevetha','Developer',9825637817);
	insert into cgvak.Emp values(2,'Naveen','Developer',9825611817);
	insert into cgvak.Emp values(3,'Riju','Designer',9825639917);
	insert into cgvak.Emp values(4,'Aakass Elango','Designer',9825237817);
	insert into cgvak.Emp values(5,'Aakash','Developer',9826737817);
	insert into cgvak.Emp values(6,'Lalith','Designer',9825633417);
	insert into cgvak.Emp values(7,'Vishal','Designer',9825787817);

	insert into cgvak.Emp(empid,empname,designation,mobile) values(10,'Jancy','Developer',9825457817);
	insert into cgvak.Emp(empid,empname,designation,mobile) values(11,'jancy','Developer',9825457817);

	select * from cgvak.Emp;

	update cgvak.Emp set empname='Aditya' where empid=8;
	update cgvak.Emp set empname='Harsha' where empid=9;

	update cgvak.Emp set mobile=9488771636 where empid=8;
	update cgvak.Emp set mobile=9488229740 where empid=9;

--SELECT COMMAND
	select * from cgvak.Emp;
	select empid,empname from cgvak.Emp;
	select empid,empname from cgvak.Emp where empid=11;
	select empid,empname from cgvak.Emp where empname='jancy';

	select * from cgvak.Emp where empname='jancy' COLLATE SQL_Latin1_General_CP1_CS_AS;-- retrieve case sensitive record

	select empid as ID,empname as 'EMPLOYEE NAME',designation from cgvak.Emp;
	
--SELECT COMMAND WITH WHERE CONDITIONS
--BETWEEN AND
--RELATIONAL AND LOGICAL

	select * from cgvak.Emp where designation='Developer';

	select empid,empname,designation from cgvak.Emp where empid between 3 and 8;

	select * from cgvak.Emp where empid>=5;
	select * from cgvak.Emp where empid<=5;

	select * from cgvak.Emp where empid>=3 and designation='Developer';

	select * from cgvak.Emp where empid>=3 or designation='';

	select * from cgvak.Emp where not empid<=3;
	select * from cgvak.Emp where NOT empid>=3 or designation='Developer';

	select * from cgvak.Emp where not empid>3 and empid<7;
	select * from cgvak.Emp where empid not between 4 and 6;

--IN AND NOT IN
	select * from cgvak.Emp where empid not in (1,3,5,7);
	select * from cgvak.Emp where designation in ('Developer','Designer');
	select * from cgvak.Emp where designation not in ('Developer','Designer');

	update cgvak.Emp set designation='Interns' where empid in(8,9);

	create table T28
	(
	empid int not null,
	empname varchar(50) not null,
	designation varchar(50) not null,
	score int not null,
	constraint pk_empid1 primary key(empid)
	);

	SELECT * FROM T28;
	insert into T28 values(1,'Nevetha','Developer',98);
	insert into T28 values(2,'Naveen','Developer',97);
	insert into T28 values(3,'Riju','Designer',96);
	insert into T28 values(4,'Aakass Elango','Designer',98);
	insert into T28 values(5,'Aakash','Developer',97);
	insert into T28 values(6,'Lalith','Designer',96);
	insert into T28 values(7,'Vishal','Designer',97);
	insert into T28 values(8,'No','Designer',97);
	insert into T28 values(9,'New','Designer',97);
	insert into T28 values(10,'Harsha','Intern',98);
	insert into T28 values(11,'Aditya','Intern',97);
	insert into T28 values(12,'Rahul','Python',96);
	insert into T28 values(13,'Cravin','Python',98);
	insert into T28 values(14,'Oviya','Intern',97);
	insert into T28 values(15,'Arun','Developer',96);
	insert into T28 values(16,'Harshan','Designer',97);
	insert into T28 values(17,'Harita','Developer',97);
	insert into T28 values(18,'Ranita','PHP',97);

--Aggregate Functions
--MIN() MAX() COUNT() AVG() SUM()
	select * from T28;
	select MIN(score)  MinScore ,max(score) as MaxScore from T28;
	select MAX(score) as MaxScore from T28;
	select AVG(score) as AvgScore from T28;
	select COUNT(score) as CountScore from T28;
	select SUM(score) as SumScore from T28;

--LIKE OPERATOR % and _
	SELECT * FROM T28 WHERE EMPNAME LIKE 'N%';
	SELECT * FROM T28 WHERE EMPNAME LIKE '%H';
	SELECT * FROM T28 WHERE EMPNAME LIKE '%A';
	SELECT * FROM T28 WHERE EMPNAME LIKE '%A%';
	SELECT * FROM T28 WHERE EMPNAME LIKE '_A%';
	SELECT * FROM T28 WHERE EMPNAME LIKE 'R___'; --atleast 4 characters
	SELECT * FROM T28 WHERE EMPNAME LIKE 'N_'; --atleast 2 characters
	SELECT * FROM T28 WHERE EMPNAME LIKE '[NLA]%';-- STARTING WITH N OR L OR A
	SELECT * FROM T28 WHERE EMPNAME NOT LIKE '[NLA]%';
	SELECT * FROM T28 WHERE EMPNAME NOT LIKE '[A-R]%';
	SELECT * FROM T28 WHERE EMPNAME LIKE '[A-R]%';--STARTING WITH A TO R

--ORDER BY
		select * from T28 ORDER BY empname;
		select * from T28 ORDER BY empname desc;
		select * from T28 ORDER BY designation,empname;
		select * from T28 ORDER BY designation,empname desc;

--GROUP BY
--The GROUP BY statement is often used with aggregate functions
--(COUNT(), MAX(), MIN(), SUM(), AVG()) to group the result-set by one or more columns.
	SELECT * FROM T28;

	SELECT COUNT(EMPNAME) as 'No of Employees',DESIGNATION FROM T28 GROUP BY DESIGNATION;


	SELECT AVG(SCORE) AS AVGSCORE, DESIGNATION FROM T28 GROUP BY DESIGNATION;
	SELECT MAX(SCORE) AS MAXSCORE, DESIGNATION FROM T28 GROUP BY DESIGNATION;
	SELECT MIN(SCORE) AS MINSCORE, DESIGNATION FROM T28 GROUP BY DESIGNATION;
	SELECT SUM(SCORE) AS SUMSCORE, DESIGNATION FROM T28 GROUP BY DESIGNATION;

--ORDER BY WITH GROUP BY
	SELECT COUNT(EMPNAME) as 'No of Employees', DESIGNATION FROM T28 GROUP BY DESIGNATION ORDER BY DESIGNATION DESC;

	SELECT SUM(SCORE) AS SUMSCORE, DESIGNATION FROM T28 GROUP BY DESIGNATION ORDER BY SUM(SCORE) DESC;

--HAVING CLAUSE
	SELECT SUM(SCORE) AS SUMSCORE, DESIGNATION FROM T28 GROUP BY DESIGNATION WHERE SUM(SCORE)>300 ORDER BY SUM(SCORE) ;--NOT ALLOWED

	SELECT SUM(SCORE) AS SUMSCORE, DESIGNATION FROM T28 GROUP BY DESIGNATION HAVING SUM(SCORE)>300 ORDER BY SUM(SCORE)  ;

--DISTINCT AVOID DISPLAYING THE DUPLICATE RECORDS
	SELECT designation FROM T28;
	SELECT DISTINCT designation FROM T28;
	SELECT count(DISTINCT designation) FROM T28;
	SELECT count(designation) FROM T28;

-----------------------------
--constraint - set a rules
--Types
--Primary (Unique and no null values)
--Unique (Unique and one null value)
--default 
--check
--Not Null
--Foreign Key

create table Department
(
DID int Primary Key, --No null values,no duplicates,only one primary key per table
DName varchar(20) Unique Not Null, --no duplicates,more than one of unique contraint,accept one null value
)

create table Employee
(
EID int Primary Key,
EName varchar(20) Not Null,
EDesignation varchar(20) default 'Trainee', --if a value is not known,we can substiute with a default value
EAge int check(EAge>=22), --based on the condition,the value can be inserted
EDeptNo int references Department(DID) --refers the values in the Department(DID) and inserts in the EDeptNo column
)

--DML - Data Manipulation Language (insert,update, delete)
--Department
insert into Department values(100,'IT'),(101,'Designing'),(102,'Development'),(103,'Training'),(104,'Admin')

insert into Department values(105,'IT');--unique key violation

--Employee
insert into Employee values(1,'John','Junior S/W Engineer',23,101);
insert into Employee values(2,'Peter','Junior S/W Engineer',24,101);

insert into Employee values(2,'Peter','Junior S/W Engineer',24,101); -- Primary key violation

insert into Employee(EID,EName,EAge,EDeptNo) values(3,'Sam',24,102);
insert into Employee(EID,EName,EAge,EDeptNo) values(10,'Dean',24,105); -- Foreign Key violation

insert into Employee values(4,'Prince','Junior S/W Engineer',20,104); -- check constraint violation

insert into Employee values(4,'Prince','Junior S/W Engineer',22,104);
insert into Employee values(5,'Shaun','Senior S/W Engineer',27,102);
insert into Employee values(6,'Jancy','Junior S/W Engineer',24,104);
insert into Employee values(7,'Dwayne','Junior S/W Engineer',24,103);
insert into Employee values(8,'Lea','Senior S/W Engineer',26,100);
insert into Employee values(9,'Lee','Junior S/W Engineer',24,103);

select * from Employee order by eid;
select * from Department order by did;

delete from Department where did=100; -- foreign key violation

--Cascading Referential Integrity
--Tables - Orders and Customers

create table customers
(
CID int Primary Key,
CName varchar(20) Not Null,
CAddress varchar(25) Not Null,
OrderID int unique Not Null
)

insert into customers values (1,'John','NY',100),(2,'Jane','NY',101),(3,'Sam','NY',102);

create table Orders
(
OrderNo int Primary Key,
OrderID int references customers(OrderID),
CID int references customers(CID)
)

insert into orders values (1,100,1),(2,101,2),(3,102,3);

select * from customers
select * from orders

--STEP 1 (No Action while delete/update)

--The DELETE statement conflicted with the REFERENCE constraint "FK__Orders__OrderID__59FA5E80". 
--The conflict occurred in database "Batch36Interns", table "dbo.Orders", column 'OrderID'.
delete from customers where CID=1;
--The UPDATE statement conflicted with the REFERENCE constraint "FK__Orders__OrderID__59FA5E80". The conflict occurred in database "Batch36Interns", table "dbo.Orders", column 'OrderID'.
update customers set Orderid=1001 where OrderID=100;

--REFERENTIAL INTEGRITY
-----------------------------
--STEP 2 (on delete cascade on update cascade)

--alter the constraint/rule for the column CID->Orders table

alter table orders drop constraint [FK__Orders__CID__5AEE82B9]
-- Orders_CID (Constraint name given by us) - foreign key(CID) - creating a fk for CID column in orders table
alter table orders add constraint Orders_CID foreign key(CID) references customers(CID) on delete cascade on update cascade;

update customers set CID=3 where CID=4

delete from customers where CID=3

select * from customers
select * from orders

--STEP 3 (on delete set null on update set null
alter table orders drop constraint Orders_CID
alter table orders add constraint Orders_CID foreign key(CID) references customers(CID) on delete set null on update set null;

alter table orders drop constraint FK__Orders__OrderID__59FA5E80 -- dropped orderid contraint

update customers set CID=3 where CID=2

update orders set cid=3 where orderno=2

delete from customers where CID=3

--STEP 4 (on delete set default on update set default)
--You cannot update or delete the row which is having the default value

drop table orders
drop table customers

create table customers
(
CID int Primary Key,
CName varchar(20) Not Null,
CAddress varchar(25) Not Null,
OrderID int unique Not Null
)

create table Orders
(
OrderNo int Primary Key IDENTITY(1,1),
OrderID int,
CID int default 1 references customers(CID) on delete set default on update set default
)

DROP TABLE ORDERS

insert into orders values (100,1),(101,2),(102,3);
insert into orders values(103,4);

select * from customers
select * from orders

update customers set CID=4 where CID=3

delete from customers where CID=2

--------------
--SEQUENCE
--CREATE 

create table demo
(
TID int,
TName varchar(20)
)

create sequence cgvak.TraineeID as int start with 1 increment by 1

insert into demo values(NEXT VALUE FOR TraineeID,'John')
insert into demo values(NEXT VALUE FOR TraineeID,'Sam')
insert into demo values(NEXT VALUE FOR TraineeID,'Paul')
insert into demo values(NEXT VALUE FOR TraineeID,'James')

select * from demo

--current sequence
SELECT * FROM sys.sequences WHERE name = 'TraineeID';

--ALTER SEQUENCE [SequenceObject] RESTART WITH 1

--To ensure the value now going to starts from 1, select the next sequence value as shown below.
SELECT NEXT VALUE FOR TraineeID;

create table demo1
(
TID int,
TName varchar(20)
)

insert into demo1 values(NEXT VALUE FOR TraineeID,'John')
insert into demo1 values(NEXT VALUE FOR TraineeID,'Sam')
insert into demo1 values(NEXT VALUE FOR TraineeID,'Paul')
insert into demo1 values(NEXT VALUE FOR TraineeID,'James')

create table demo2
(
TID int,
TName varchar(20)
)

insert into demo2 values(NEXT VALUE FOR TraineeID,'John');
insert into demo2 values(NEXT VALUE FOR TraineeID,'Sam');
insert into demo2 values(NEXT VALUE FOR TraineeID,'Paul');
insert into demo2 values(NEXT VALUE FOR TraineeID,'James');

select * from demo
select * from demo1
select * from demo2

--TRUNCATE
truncate table demo1

--ALTER THE SEQUENCE AND RESET THE VALUE
alter sequence TraineeID restart with 100 increment by 2

--drop sequence
drop sequence TraineeID

--------------------
--Identity -auto-increment
--Syntax: IDENTITY [(seed,increment)]
/*Seed: Starting value of a column. The default value is 1.
Increment: It specifies the incremental value that is added to the identity column 
value of the previous row. 
The default value is 1.*/

Create Table Person
(
     PersonId int identity(1, 1),
     Name nvarchar(20)
);

Insert into Person values ('Nevetha');
Insert into Person values ('James');
select * from Person;

Insert into Person values(3,'Jancy');--not correct format to insert in identity column
select * from Person;

/*To explicitly supply a value for the identity column

First, turn on identity insert – SET Identity_Insert Person ON
Secondly, you need to specify the identity column name in the insert query as shown below*/

SET Identity_Insert Person ON;

Insert into Person values(3,'Jancy'); -- specify the column list

Insert into Person(PersonId,Name) values(3,'Jancy');

Insert into Person values('Sam');--identity will not work

SET Identity_Insert Person OFF;

Insert into Person values('Jamie');

select * from Person;

--Reset the Identity Column Value in SQL Server
DBCC CHECKIDENT(Person, RESEED, 0); --Use DBCC command to reset the identity column value

Insert into Person values('Dean');

Select SCOPE_IDENTITY()
Select @@IDENTITY
Select IDENT_CURRENT('Person')

/*
SCOPE_IDENTITY(): The SCOPE_IDENTITY() built-in function returns the last identity column value that is created within the same session and the same scope.
@@IDENTITY: The @@IDENTITY() built-in function returns the last identity column value that is created in the same session but with any scope.
IDENT_CURRENT(‘TableName’): The IDENT_CURRENT() built-in function returns the last identity column value that is created for a specific table across any session and any scope.
*/
--In detail in triggers

--------
/*What is a synonym in SQL Server

In SQL Server, a synonym is an alias or alternative name for a database object such as a table,
view, stored procedure, user-defined function, and sequence.
 
A synonym provides you with many benefits if you use it properly.*/

--1) Creating a synonym within the same database example

select * from cgvak.Emp;

select * from Emp;

select * from demo;

CREATE SYNONYM Emp FOR cgvak.Emp;

Create Table cgvak.Unit2EmployeeDetails
(
     PersonId int identity(1, 1),
     Name nvarchar(20)
);

select * from cgvak.Unit2EmployeeDetails;
CREATE SYNONYM cgvak.U2Emp FOR cgvak.Unit2EmployeeDetails;
select * from cgvak.U2Emp;

--Removing a synonym
DROP SYNONYM IF EXISTS Emp;

--2)B) Creating a synonym for a table in another database

CREATE DATABASE dml;
GO

USE dml;
GO

CREATE SCHEMA purchasing;
GO

CREATE TABLE purchasing.suppliers
(
    supplier_id   INT
    PRIMARY KEY IDENTITY, 
    supplier_name NVARCHAR(100) NOT NULL
);

--switch to Batch36Interns database

use Batch36Interns

CREATE SYNONYM suppliers 
FOR dml.purchasing.suppliers;

SELECT * FROM suppliers;
select * from dml.purchasing.suppliers;

--Listing all synonyms of a database

--A) Listing synonyms using Transact-SQL command

SELECT 
    name, 
    base_object_name, 
    type
FROM 
    sys.synonyms
ORDER BY 
    name;

--B) Listing synonyms using SQL Server Management Studio

--When to use synonyms
--You will find some situations which you can effectively use synonyms.

--1) Simplify object names
--2) Enable seamless object name changes

/*Benefits of synonyms
Synonym provides the following benefit if you use them properly:

Provide a layer of abstraction over the base objects.
Shorten the lengthy name e.g., a very_long_database_name.with_schema.and_object_name with a simplified alias.
Allow backward compatibility for the existing applications when you rename database objects such as tables, views, stored procedures, user-defined functions, and sequences.*/

---
SELECT ABS(-243.5) as abs; --absolute value
SELECT ACOS(0.25) as acos;
SELECT ASIN(0.25) as asin;
SELECT ATAN(2.5) as atan;
SELECT CEILING(25.75) as ceiling;
SELECT CEILING(25.05) as ceiling;
SELECT COS(30) as cos;
SELECT COT(6) as cot;
SELECT DEGREES(1.5) as degrees;--It converts a radian value into degrees.
SELECT DEGREES(PI()) as pidegree;
SELECT EXP(10) as exp;
SELECT FLOOR(25.99) as floor;
SELECT ROUND(235.414, 2) AS RoundValue;
SELECT SIGN(255.5);
SELECT SQUARE(4);
--RAND(seed)
--seed	Optional. If seed is specified, it returns a repeatable sequence of random numbers. 
--If no seed is specified, it returns a completely random number
SELECT RAND();--no seed value - so it returns a completely random number >= 0 and <1
SELECT RAND(6);
SELECT RAND()*(10-5+1)+5;--Return a random number >= 5 and <=10:
SELECT RAND()*(10-5)+5;--Return a random decimal number >= 5 and <10:
SELECT POWER(4, 2);

--String Functions
select * from T28;
SELECT empname,ASCII(empname) AS NumCodeOfFirstChar FROM T28;

select ASCII('A');
select ASCII('a');

SELECT CHAR(130) AS CodeToCharacter;

SELECT CHARINDEX('t', 'Customer') AS MatchPosition;--CHARINDEX(substring, string, start)
SELECT CHARINDEX('OM', 'Customer') AS MatchPosition;
SELECT CHARINDEX('mer', 'Customer') AS MatchPosition;

select empname,charindex('a',empname) from T28;

SELECT CONCAT('Hello',' ','Trainees');
SELECT 'Welcome'+' '+'to'+' '+'CG VAK';

select * from T28;
select concat(empname,' is a ',designation) as 'Employee Details' from T28;

SELECT DATALENGTH('CG VAK');
SELECT empname,DATALENGTH(empname) from T28;

/*The DIFFERENCE() function compares two SOUNDEX values, and returns an integer.
The integer value indicates the match for the two SOUNDEX values, from 0 to 4.
0 indicates weak or no similarity between the SOUNDEX values.
4 indicates strong similarity or identically SOUNDEX values.*/

SELECT DIFFERENCE('Batch', 'Trainees');

--Return a string with 10 spaces:
SELECT concat(empname,space(1),'is a',space(1),designation) as 'Employee Details' from T28;

SELECT STR(185.476, 6, 2);--STR(number, length, decimals)
SELECT STR(185.5);

--The STUFF() function deletes a part of a string and then inserts another part into the string, starting at a specified position.
SELECT STUFF('Hello Trainees', 1, 5, 'Hi');--STUFF(string, start, length, new_string)
SELECT STUFF('Hi Trainees!', 4, 9, 'Interns!!!');
SELECT STUFF('Hi Trainees!', 12, 1, ' Welcome!!!');

--The SUBSTRING() function extracts some characters from a string.
SELECT SUBSTRING('Hello Trainees', 1, 5) AS ExtractString;--SUBSTRING(string, start, length)
select SUBSTRING('Hello Trainees',7,8) as ExtractString;

SELECT designation,SUBSTRING(designation, 1, 3) AS ExtractString from T28;

SELECT empname,UNICODE(empname) AS UnicodeOfFirstChar from T28;
SELECT empname,UPPER(empname) AS UpperCaseValues from T28;
SELECT empname,LOWER(empname) AS LowerCaseValues from T28;

------------------------------------
--JOINS 
--JOIN CLAUSE - combine rows from 2 or more tables based on a common column
--TYPES - INNER,OUTER(LEFT,RIGHT,FULL),SELF,CROSS

create table Students
(
SID int Primary Key,
SName varchar(20) Not Null,
SDept int Unique Not null -- DID int unique Not Null
)

create table Student_Dept
(
DID int Primary Key,
DName varchar(20),
DHead varchar(20)
)

select * from Students
select * from Student_Dept

insert into Students values(1,'John',101),(2,'Peter',102),(3,'Sam',103),(4,'Lea',104),(5,'Lee',105),(6,'Shaun',106)
insert into Student_Dept values(101,'BCA','Jancy'),(102,'BBA','Dwayne'),(103,'BCOM','Jose'),(104,'BSC','Prince'),(105,'BBA','Stella'),(106,'BBM','Lisa')

--INNER JOIN - COMMON RECORDS FROM BOTH THE TABLES
select SID,SName,DID,DName,DHead from Students inner join Student_Dept on SDept=DID;

select * from Students;

insert into Students values(7,'Paul',107),(8,'Daisy',108),(9,'Tom',109)

--Table alias
select Students.SID,Students.SName,Student_Dept.DID,Student_Dept.DName,Student_Dept.DHead from Students 
inner join Student_Dept 
on 
Students.SDept=Student_Dept.DID;

--Short alias for the tables
select s.SID,s.SName,sd.DID,sd.DName,sd.DHead 
from Students as s inner join Student_Dept as sd 
on s.SDept=sd.DID;

select * from Students
select * from Student_Dept

--OUTER JOIN - LEFT,RIGHT,FULL

--LEFT - Students(Left) and Student_Dept(Right)
--All the rows from the left table and replace the non-matching values with NULL in the right table
select s.SID,s.SName,sd.DID,sd.DName,sd.DHead 
from Students as s LEFT join Student_Dept as sd on s.SDept=sd.DID;

--RIGHT - Students(Left) and Student_Dept(Right)
--All the rows from the right table and replace the non-matching values with NULL in the left table
select s.SID,s.SName,sd.DID,sd.DName,sd.DHead 
from Students as s RIGHT join Student_Dept as sd on s.SDept=sd.DID;

insert into Student_Dept values(110,'MCA','JOANNE'),(111,'MBA','DEREK')

--All the rows from the right table AND left table and replace the non-matching values with NULL in the both table
select s.SID,s.SName,sd.DID,sd.DName,sd.DHead 
from Students as s FULL join Student_Dept as sd on s.SDept=sd.DID;


select * from Students
select * from Student_Dept
select * from Student_Rep

--alter the Students table
alter table Students add SRep varchar(20)

create table Student_Rep
(
SID int Primary Key,
SName varchar(20) unique Not Null
)

--JOIN 3 TABLES
select * from Students
select * from Student_Dept
select * from Student_Rep

select * from Student_Rep;
insert into Student_Rep values (1,'Sam'),(2,'Daisy');

select s.SID,s.SName,s.SRep,sd.DID,sd.DName,sd.DHead 
from Students as s 
inner join Student_Dept as sd on s.SDept=sd.DID 
inner join Student_Rep as sr on s.SRep=sr.SName;


update Students set SRep='Sammy' where SId in(1,2,3,4);
update Students set SRep='Daisy' where SId in(5,6,7,8,9);

create table EmployeeManager
(
EID int Primary Key,
EName varchar(30),
EDesignation varchar(30),
EManager int 
)

select * from EmployeeManager;

select distinct e.EID,e.EName,e.EDesignation,m.EManager from EmployeeManager e
inner join
EmployeeManager m
on
e.EId=m.EManager;

---------------------------------
CREATE TABLE onlinecustomers (customerid INT PRIMARY KEY IDENTITY(1,1) ,CustomerName VARCHAR(100) 
,CustomerCity VARCHAR(100) ,Customermail VARCHAR(100));

CREATE TABLE orders1 (orderId INT PRIMARY KEY IDENTITY(1,1) , customerid INT  ,
ordertotal float ,discountrate float ,orderdate DATETIME);

CREATE TABLE sales (salesId INT PRIMARY KEY IDENTITY(1,1) , 
orderId INT  ,
salestotal FLOAT);

--SELECT
select * from onlinecustomers;

select * from orders1;

select * from sales;

--CROSS JOIN
   SELECT customerName, customercity, customermail, ordertotal
   FROM onlinecustomers
   CROSS JOIN
   orders1
   CROSS JOIN
   sales
   WHERE onlinecustomers.customerid = orders1.customerid 
   AND orders1.orderId=sales.orderId;

--UPDATE JOIN
UPDATE orders1  
SET discountrate = discountrate + 2   
FROM orders1 o  
INNER JOIN sales s     
ON o.orderId = s.orderId;  

------------------------------------------------------
--VIEW - Virtual table
--Types of Views
--In SQL Server we have two types of views.

--1)System Defined Views
/*System-defined Views are predefined Views that already exist in the Master database of SQL Server. 
These are also used as template Views for all newly created databases. 
These system Views will be automatically attached to any user-defined database.*/

--Information Schema View
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME='Emp';

--Catalog View
select * from sys.tables ;

--Dynamic Management View
/*These Views give the administrator information of the database about the current state of the SQL Server machine. 
These values help the administrator to analyze problems and tune the server for optimal performance. 
These are of two types:*/

/*Server-scoped Dynamic Management View
These are stored only in the Master database.

Database-scoped Dynamic Management View
These are stored in each database.*/

 --To see all SQL Server connections
SELECT connection_id,session_id,client_net_address,auth_scheme
FROM sys.dm_exec_connections ;

--2)User Defined Views
--These types of view are defined by users. We have two types of user-defined views.

--Simple View
--When we create a view on a single table, it is called a simple view.

select * from Students

-- Create view on single table Trainees35
create VIEW Students_Daisy_SRep
AS
select * from Students where SRep='Daisy';

select * from Students_Daisy_SRep;

create VIEW cgvak.Students_Sammy_SRep
AS
select * from Students where SRep='Sammy';

select * from cgvak.Students_Sammy_SRep;

--In the simple view we can insert, update, delete data. 
--We can only insert data in a simple view if we have a primary key and all not null fields in the view.

insert into Students_Daisy_SRep values(10,'Jamie',110,'Daisy');
select * from Students_Daisy_SRep; -- VIEW
select * from Students; --TABLE

update Students_Daisy_SRep set SName='Dean' where SID=10;

delete from Students_Daisy_SRep where SID=10;

--Complex View
--When we create a view on more than one table, it is called a complex view.

create view cgvak.onlineshoppingview
as
SELECT customerName, customercity, customermail, ordertotal,salestotal
FROM onlinecustomers AS c
   FULL JOIN
   orders1 AS o
   ON c.customerid = o.customerid
   FULL JOIN
   sales AS s
   ON o.orderId = s.orderId

select * from cgvak.onlineshoppingview;

--We can only update data in a complex view. We can't insert data in a complex view.

update cgvak.onlineshoppingview set salestotal=salestotal-50;

select * from cgvak.onlineshoppingview;

-------------------------------------------------
/*SQL indexes
An index is a schema object. 
It is used by the server to speed up the retrieval of rows by using a pointer. 
It can reduce disk I/O(input/output) by using a rapid path access method to locate data quickly. 
An index helps to speed up select queries and where clauses, but it slows down data input, 
with the update and the insert statements. 
Indexes can be created or dropped with no effect on the data. 

For example, if you want to reference all pages in a book that discusses a certain topic, 
you first refer to the index, which lists all the topics alphabetically and 
is then referred to one or more specific page numbers. */

--CREATE INDEX index ON TABLE column;

-- CREATE INDEX index ON TABLE (column1, column2,.....); --For multiple columns

--CREATE UNIQUE INDEX index ON TABLE column;
--Unique indexes are used for the maintenance of the integrity of the data present 
--in the table as well as for the fast performance, 
--it does not allow multiple values to enter into the table. 

/*When should indexes be created ? 
 
A column contains a wide range of values
A column does not contain a large number of null values
One or more columns are frequently used together in a where clause or a join condition

When should indexes be avoided ? 
 
The table is small
The columns are not often used as a condition in the query
The column is updated frequently*/

--DROP INDEX index; --drop/delete index

--ALTER INDEX IndexName ON TableName REBUILD; --modify

--select * from USER_INDEXES;  --confirming the index

--EXEC sp_rename  index_name, new_index_name,  N'INDEX'; 

/*Types of indexes in SQL Server
SQL Server Indexes are divided into two types. They are as follows:

Clustered index
Non- clustered index*/

/*The Clustered Index in SQL Server defines the order in which the data is physically stored in a table. 
In the case of a clustered index,  the leaf node store the actual data. 
As the leaf nodes store the actual data a table can have only one clustered index. 
The Clustered Index by default was created when we created the primary key constraint for that table. 
That means the primary key column creates a clustered index by default.
When a table has a clustered index then that table is called a clustered table.
If a table has no clustered index its data rows are stored in an unordered structure.*/

 /*In SQL Server Non-Clustered Index, the arrangement of data in the index table 
 will be different from the arrangement of data in the actual table. 
 The data is stored in one place and the index is stored in another place. 
 Moreover, the index will have pointers to the storage location of the actual data.*/

 select * from trainees35 where empid=115 ; --display execution or ctrl+L
 --You will not find any performance issues currently as the number of records is less. 
 --But if your table contains a huge amount of data let say 1000000 records, then it will definitely take much more time to get the data.

 --CREATE CLUSTERED INDEX index_name ON table_name(column_name ASC);

 --Creating a non-clustered index is basically the same as creating clustered index,
 --but instead of specifying the CLUSTERED clause we specify NONCLUSTERED.
 --We can also omit this clause altogether as a non-clustered is the default when creating an index. 

 --CREATE INDEX index_name ON table_name(column_name ASC);

 --DROP INDEX table_name.index_name;

select * from EmployeeManager;

create clustered index ManId_EmpMan on EmployeeManager(EManager);

create index ManId_EmpMan on EmployeeManager(EManager);

drop index EmployeeManager.ManId_EmpMan;

create unique index EmpName_EmpMan on EmployeeManager(EName);

EXEC sp_helpindex 'EmployeeManager'

SELECT
 name AS Index_Name,
 type_desc  As Index_Type,
 is_unique,
 OBJECT_NAME(object_id) As Table_Name
FROM
 sys.indexes
WHERE
 object_id = OBJECT_ID('EmployeeManager');

--INNER JOIN 3 TABLES (ctrl+L) Excecution plan
SELECT OC.CUSTOMERID,customerName, customercity, customermail, salestotal,o.orderid
FROM onlinecustomers AS oc
   INNER JOIN
   orders1 AS o
   ON oc.customerid = o.customerid
   INNER JOIN
   sales AS s
   ON o.orderId = s.orderId;

--The Index scan retrieves all rows from the specified table. 
--Therefore, it might be suitable for small tables, but retrieving 
--all rows from that table is not optimal for SQL Server if it has a massive number of records. 
--The Index Seek refers only to the qualified rows and pages, i.e., it is selective in nature. 
--Therefore, the Index seek is faster compared to Index scans. 

--A filtered index is created simply by adding a WHERE clause to any non-clustered index creation statement.

--CREATE NONCLUSTERED INDEX index_name ON table_name (column_name) WHERE condition

create index des_empman on EmployeeManager(EDesignation) where EDesignation='Dev'

select EDesignation from EmployeeManager where EDesignation='Dev';
----------------------------------------------------------------------------------
create table Batch35
(
TID int,
TName varchar(25),
TDesignation varchar(25)
);
--Select-DQL
select * from Batch35
insert into Batch35 values(1,'John',3500);

--insert - DML
insert into Batch35 values(1,'John','HR');
insert into Batch35 values(2,'Peter','Tester');
insert into Batch35 values(3,'Sam','Developer');
insert into Batch35 values(4,'Dean','Designer');
insert into Batch35 values(5,'Paul','HR');
insert into Batch35(TID,TName) values(6,'Dwayne');
select * from batch35;
alter table batch35 add salary int;
update batch35 set salary=20000;
/*RANK Function in SQL Server
The RANK Function in SQL Server is a kind of Ranking Function. 
This function will assign the number to each row within the partition of an output. 
It assigns the rank to each row as one plus the previous row rank.
When the RANK function finds two values that are identical within the same partition, 
it assigns them with the same rank number. 
In addition, the next number in the ranking will be the previous rank plus duplicate numbers. 
Therefore, this function does not always assign the ranking of rows in consecutive order.

The RANK function is also a sub-part of window functions. 
The following points should be remembered while using this function:

It always works with the OVER() clause.
It assigns a rank to each row based on the ORDER BY clause.
It assigns a rank to each row in consecutive order.
It always assigns a rank to rows, starting with one for each new partition.*/

--RANK() Function
--This function is used to determine the rank for each row in the result set.
--skips the rank - likerank system in schools

select Tid,Tname,Tdesignation from batch35;

SELECT Tid,Tname,Tdesignation,Salary,
RANK () OVER (ORDER BY salary desc) AS Rank_No   
FROM batch35; 

--PARTITION BY CLAUSE
SELECT Tid,Tname,Tdesignation,Salary,
RANK () OVER (partition by Tdesignation ORDER BY salary desc) AS Rank_No   
FROM batch35; 

/*In the above example
The OVER clause sets the partitioning and ordering of a result before the associated window function is applied.
The PARTITION BY clause divides the output produces by the FROM clause into the partition. 
Then the function is applied to each partition and re-initialized when the division border crosses partitions. 
If we have not defined this clause, the function will treat all rows as a single partition.
The ORDER BY is a required clause that determines the order of the rows in a descending or ascending manner
based on one or more column names before the function is applied.*/

 /*ROW_NUMBER() Function
This function is used to return the unique sequential number for each row within its partition. 
The row numbering begins at one and increases by one until the partition's total number of rows is reached.
It will return the different ranks for the row having similar values that make it different from the RANK() function.*/
SELECT Tid,Tname,Tdesignation,Salary,
ROW_NUMBER () OVER (ORDER BY salary desc) AS Rank_No   
FROM batch35; 

--PARTITION BY CLAUSE
SELECT Tid,Tname,Tdesignation,Salary,
ROW_NUMBER () OVER (partition by Tdesignation ORDER BY salary desc) AS Rank_No   
FROM batch35;  

/*DENSE_RANK() Function
This function assigns a unique rank for each row within a partition as per the specified column value without any gaps. 
It always specifies ranking in consecutive order. 
If we get a duplicate value, this function will assign it with the same rank, and the next rank being the next sequential number.
This characteristic differs DENSE_RANK() function from the RANK() function. */

SELECT Tid,Tname,Tdesignation,Salary,
DENSE_RANK () OVER (ORDER BY salary desc) AS Rank_No   
FROM batch35; 

--PARTITION BY CLAUSE
SELECT Tid,Tname,Tdesignation,Salary,
DENSE_RANK () OVER (partition by Tdesignation ORDER BY salary desc) AS Rank_No   
FROM batch35;  

/*NTILE(N) Function
This function is used to distribute rows of an ordered partition into a pre-defined number (N) of approximately equal groups. 
Each row group gets its rank based on the defined condition and starts numbering from one group. 
It assigns a bucket number for every row in a group representing the group to which it belongs.*/

SELECT Tid,Tname,Tdesignation,Salary,
NTILE (2) OVER (ORDER BY salary desc) AS Rank_No   
FROM batch35; 
SELECT Tid,Tname,Tdesignation,Salary,
NTILE (3) OVER (ORDER BY salary desc) AS Rank_No   
FROM batch35; 

--PARTITION BY CLAUSE
SELECT Tid,Tname,Tdesignation,Salary,
NTILE (2) OVER (partition by Tdesignation ORDER BY salary desc) AS Rank_No   
FROM batch35;  

-------------------------------------------------------------------
--The FIRST_VALUE() function is a window function that returns the first value in an ordered partition of a result set.
select * from batch35;
SELECT 
    Tid,Tname,Tdesignation,Salary,
    FIRST_VALUE(SALARY) OVER(ORDER BY salary DESC) firstvalue
FROM 
    batch35;

SELECT 
	Tname,Tdesignation,salary,
    FIRST_VALUE(salary) OVER(
        ORDER BY salary
    ) lowest_salary
FROM 
	batch35;

SELECT 
	Tname,Tdesignation,salary,
    FIRST_VALUE(salary) OVER(
        partition by Tdesignation ORDER BY salary
    ) lowest_salary
FROM 
	batch35;

--The LAST_VALUE() function is a window function that returns the last value in an ordered partition of a result set.

SELECT Tname, 
Tdesignation, salary, LAST_VALUE(salary) 
OVER 
(ORDER BY Tdesignation ASC ) AS Last_salary
FROM batch35;

--SQL Server LEAD() is a window function that provides access to a row at a specified physical offset which follows the current row.
SELECT 
    Tname,Tdesignation,salary,
    FIRST_VALUE(salary) OVER(ORDER BY salary) firstvalue
FROM 
    batch35;

SELECT 
    Tname,Tdesignation,salary,
	LEAD(salary,1) OVER(ORDER BY salary) Lead
FROM 
    batch35;


--SQL Server LAG() is a window function that provides access to a row at a specified physical offset which comes before the current row.

SELECT 
    Tname,Tdesignation,salary,
	LAG(salary,1) OVER(ORDER BY salary) Lag
FROM 
    batch35;

--The CUME_DIST() function calculates the cumulative distribution of a value within a group of values. 
--Simply put, it calculates the relative position of a value in a group of values.

SELECT 
    Tname,Tdesignation,salary,
    CUME_DIST() OVER(ORDER BY Tdesignation) cumulative
FROM 
    batch35;--The result of CUME_DIST() is greater than 0 and less than or equal to 1.

--The PERCENT_RANK() function is similar to the CUME_DIST() function. 
--The PERCENT_RANK() function evaluates the relative standing of a value within a partition of a result set.

SELECT 
    Tname,Tdesignation,salary,
    PERCENT_RANK() OVER(ORDER BY salary) percent_rank
FROM 
    batch35;--The result of PERCENT_RANK() is greater than 0 and less than or equal to 1.

SELECT 
    Tname,Tdesignation,salary,
    format(PERCENT_RANK() OVER(ORDER BY salary),'C','en-US') percentage
FROM 
    batch35;
------------------------------------------------------------------------------
--Create Customers table
CREATE TABLE Customers1
(
CustID INT PRIMARY KEY IDENTITY(50,5),
FirstName VARCHAR(20),
LastName VARCHAR(20)
)

--Populate Customers it with data
INSERT INTO Customers1(FirstName, LastName)
VALUES
('Joshua','Porter'),
('Andrew','Bluefield'),
('Jack','Donovan'),
('Cindy','Thatcher'),
('Gordon','Acres'),
('Gretchen','Hamilton')
--Create Products table
CREATE TABLE Products1
(
ProductID INT PRIMARY KEY IDENTITY(20,2),
ProductName VARCHAR(20),
Price DECIMAL(5,2)
)

--Populate Products table with data
INSERT INTO Products1 (ProductName, Price)
VALUES
('Large Bench',198.00),
('Small Bench',169.40),
('Coffee Table',220.00),
('Side Tables',265.20),
('Coat Rack',45.00)

--Create Orders table
CREATE TABLE Orders2
(
OrderID INT PRIMARY KEY IDENTITY(100,10),
CustID INT,
ProdID INT,
Qty TINYINT,
Orderdate DATETIME
)

--Populate Orders table with data
INSERT INTO Orders2(CustID, ProdID, Qty, Orderdate)
VALUES
(55, 22, 1, '6/1/2021'),
(60, 28, 2, '6/6/2021'),
(75, 26, 1, '6/13/2021'),
(50, 20, 1, '7/1/2021'),
(55, 28, 1, '7/6/2021'),
(65, 24, 1, '7/14/2021'),
(55, 26, 1, '7/18/2021'),
(50, 26, 1, '7/24/2021'),
(70, 24, 1, '8/6/2021'),
(70, 26, 1, '8/6/2021'),
(70, 22, 3, '9/1/2021')

SELECT C.CustID, C.FirstName, C.LastName, P.ProductName, P.Price as 'Product Price', 
O.Qty, O.OrderDate
FROM Orders2 as O
INNER JOIN Customers1 AS C
ON O.CustID = C.CustID
INNER JOIN Products1 as P
ON O.ProdID = P.ProductID

--FIRST_VALUE
SELECT C.CustID, C.FirstName, C.LastName, P.ProductName, P.Price as 'Product Price', O.OrderDate as OrderDate,
FIRST_VALUE(P.Price)
OVER(PARTITION BY O.CustID ORDER BY O.OrderDate) AS 'First value each customer id'
FROM Orders2 as O
INNER JOIN Customers1 AS C
ON O.CustID = C.CustID
INNER JOIN Products1 as P
ON O.ProdID = P.ProductID

--LAG
SELECT C.CustID, C.FirstName, C.LastName, P.ProductName, P.Price as 'Product Price', 
LAG(P.Price)
OVER(PARTITION BY O.CustID ORDER BY O.OrderDate) AS 'Cost of previous product'
FROM Orders2 as O
INNER JOIN Customers1 AS C
ON O.CustID = C.CustID
INNER JOIN Products1 as P
ON O.ProdID = P.ProductID

--LEAD
SELECT C.CustID, C.FirstName, C.LastName, P.ProductName, P.Price as 'Product Price', 
LEAD(P.Price)
OVER(PARTITION BY O.CustID ORDER BY O.OrderDate) AS 'Cost of next product'
FROM Orders2 as O
INNER JOIN Customers1 AS C
ON O.CustID = C.CustID
INNER JOIN Products1 as P
ON O.ProdID = P.ProductID

--CUME_DIST()
SELECT C.CustID, C.FirstName, C.LastName, P.ProductName, P.Price as 'Product Price', 
CUME_DIST()
OVER(PARTITION BY O.CustID ORDER BY O.OrderDate) AS 'Cost of previous product'
FROM Orders2 as O
INNER JOIN Customers1 AS C
ON O.CustID = C.CustID
INNER JOIN Products1 as P
ON O.ProdID = P.ProductID

SELECT C.CustID, C.FirstName, C.LastName, P.ProductName, P.Price as 'Product Price', 
format(PERCENT_RANK() OVER(PARTITION BY O.CustID ORDER BY O.OrderDate),'c', 'fr-FR') percentage -- C->currency,P-%
FROM Orders2 as O
INNER JOIN Customers1 AS C
ON O.CustID = C.CustID
INNER JOIN Products1 as P
ON O.ProdID = P.ProductID

SELECT C.CustID, C.FirstName, C.LastName, P.ProductName, P.Price as 'Product Price', 
format(PERCENT_RANK() OVER(PARTITION BY O.CustID ORDER BY O.OrderDate),'c') percentage -- C->currency,P-%
FROM Orders2 as O
INNER JOIN Customers1 AS C
ON O.CustID = C.CustID
INNER JOIN Products1 as P
ON O.ProdID = P.ProductID

SELECT C.CustID, C.FirstName, C.LastName, P.ProductName, P.Price as 'Product Price', 
format(PERCENT_RANK() OVER(PARTITION BY O.CustID ORDER BY O.OrderDate),'c','en-IN') percentage -- C->currency,P-%
FROM Orders2 as O
INNER JOIN Customers1 AS C
ON O.CustID = C.CustID
INNER JOIN Products1 as P
ON O.ProdID = P.ProductID

------------------------------

--The CAST() function converts a value (of any type) into a specified datatype.
SELECT CAST(25.65 AS int) as Number;

SELECT CAST(25.65 AS varchar) as Character;

SELECT CAST('2017-08-25' AS datetime) as DateTime;


--The CONVERT() function converts a value (of any type) into a specified datatype
SELECT CONVERT(int, 25.65);

SELECT CONVERT(varchar, 25.65);

SELECT CONVERT(datetime, '2017-08-25');

SELECT CONVERT(varchar, '2017-08-25');

--CAST is part of the ANSI-SQL specification; whereas, CONVERT is not.  In fact, CONVERT is SQL implementation-specific.
--CONVERT differences lie in that it accepts an optional style parameter that is used for formatting.
--For example, when converting a DateTime datatype to Varchar, you can specify the resulting date’s format, such as YYYY/MM/DD or MM/DD/YYYY.

--The COALESCE() function returns the first non-null value in a list.
SELECT COALESCE(NULL, NULL, NULL, 'Hello', NULL, 'Trainees') as FirstNotNull;
SELECT COALESCE(NULL, 1, 2, 'Welcome') as FirstNotNull;

--The CURRENT_USER function returns the name of the current user in the SQL Server database.
SELECT CURRENT_USER as DefaultSchema;

--The IIF() function returns a value if a condition is TRUE, or another value if a condition is FALSE.
SELECT IIF(500<1000, 'YES', 'NO') as Result;
SELECT IIF(500>1000, 5, 10) as Result;

/*GROUPING SET is an extension of the GROUP BY clause. 
The GROUP BY statement is GROUPING SET is an extension of the GROUP BY clause. 
The GROUP BY statement is used to summarize the data in conjunction with aggregate functions such as SUM, AVG, COUNT, etc. 
It groups the result set based on the single or multiple columns. 
The GROUPING SET was first introduced with the SQL Server 2008 version.*/
select * from batch35;

SELECT SUM(salary) AS TotalSalary  ,TDesignation
FROM batch35  
GROUP BY TDesignation;

SELECT SUM(salary) AS TotalSalary  ,TDesignation
FROM batch35  
GROUP BY TDesignation,Salary;

select * from batch35 order by TDesignation;
--GROUPING SETS
SELECT COALESCE(TDESIGNATION, 'All designations Total') as Designation, SUM(salary) AS TotalSalary  
FROM batch35   
GROUP BY GROUPING SETS  
(  
(tdesignation,salary) ,
(tdesignation) ,
()
)   
ORDER BY tdesignation;  

--ROLLUP
/*The ROLLUP is an extension of the GROUP BY clause. 
The ROLLUP option allows you to include extra rows that represent the subtotals, 
which are commonly referred to as super-aggregate rows, along with the grand total row. 
By using the ROLLUP option, you can use a single query to generate multiple grouping sets.*/

SELECT 
    COALESCE(tDESIGNATION, 'All designations Total') as Designation, SUM(salary) AS TotalSalary  
FROM
    BATCH35
GROUP BY DESIGNATION;

SELECT 
     COALESCE(TDESIGNATION, 'All designations Total') as Designation, SUM(salary) AS TotalSalary  
FROM
    BATCH35
GROUP BY ROLLUP (tDESIGNATION);

--CUBE
--CUBE is an extension of the GROUP BY clause. CUBE allows you to generate subtotals
--the CUBE extension will generate subtotals for all combinations of grouping columns specified in the GROUP BY clause.
  CREATE TABLE employee1
  (
      id INT PRIMARY KEY,
      name VARCHAR(50) NOT NULL,
      gender VARCHAR(50) NOT NULL,
      salary INT NOT NULL,
      department VARCHAR(50) NOT NULL
   )
   select * from employee1

   INSERT INTO employee1
  VALUES
  (1, 'David', 'Male', 5000, 'Sales'),
  (2, 'Jim', 'Female', 6000, 'HR'),
  (3, 'Kate', 'Female', 7500, 'IT'),
  (4, 'Will', 'Male', 6500, 'Marketing'),
  (5, 'Shane', 'Female', 5500, 'Finance'),
  (6, 'Shed', 'Male', 8000, 'Sales'),
  (7, 'Vik', 'Male', 7200, 'HR'),
  (8, 'Vince', 'Female', 6600, 'IT'),
  (9, 'Jane', 'Female', 5400, 'Marketing'),
  (10, 'Laura', 'Female', 6300, 'Finance'),
  (11, 'Mac', 'Male', 5700, 'Sales'),
  (12, 'Pat', 'Male', 7000, 'HR'),
  (13, 'Julie', 'Female', 7100, 'IT'),
  (14, 'Elice', 'Female', 6800,'Marketing'),
  (15, 'Wayne', 'Male', 5000, 'Finance')

  SELECT department, sum(salary) as Salary_Sum
  FROM employee1
  GROUP BY department;

  SELECT coalesce (department, 'All Departments') AS Department,coalesce (gender,'All Genders') AS Gender,
  sum(salary) as Salary_Sum
  FROM employee1
  GROUP BY ROLLUP (department,gender);

  SELECT
  coalesce (department, 'All Departments') AS Department,
  coalesce (gender,'All Genders') AS Gender,
  sum(salary) as Salary_Sum
  FROM employee1
  GROUP BY CUBE (department, gender);

/*The CHOOSE() function returns the item from a list of items at a specified index.

The following shows the syntax of the CHOOSE() function:

CHOOSE ( index, elem_1, elem_2 [, elem_n ] )*/

--example 1
SELECT CHOOSE(2, 'First', 'Second', 'Third') Result;

--example 2
create table ordersChoose
(
orderid int,
orderdate date
);
select * from ordersChoose;

SELECT orderid,orderdate,
      CHOOSE(MONTH([orderdate]),'January','February','March','April','May','June',
      'July','August','September','October','November','December') AS ordermonth
  FROM ordersChoose;

insert into ordersChoose values(1,'2023-01-05'),(2,'2023-02-05'),(3,'2023-12-05'),(4,'2023-05-05'),(5,'2023-07-05'),(6,'2023-10-05'),(7,'2023-08-05')
--example 3
SELECT CHOOSE(1, 'Apple', 'Orange', 'Kiwi', 'Cherry') AS Result1;

SELECT CHOOSE(2, 'Apple', 'Orange', 'Kiwi', 'Cherry') AS Result2;

SELECT CHOOSE(3, 'Apple', 'Orange', 'Kiwi', 'Cherry') AS Result3;

SELECT CHOOSE(4, 'Apple', 'Orange', 'Kiwi', 'Cherry') AS Result4;

SELECT CHOOSE(5, 'Apple', 'Orange', 'Kiwi', 'Cherry','Strawberry') AS Result5;

SELECT CHOOSE(6, 'Apple', 'Orange', 'Kiwi', 'Cherry','Strawberry') AS Result5;


/*The SQL CASE Statement
The CASE statement goes through conditions and returns a value when the first condition is met (like an if-then-else statement). 
So, once a condition is true, it will stop reading and return the result. 
If no conditions are true, it returns the value in the ELSE clause.
If there is no ELSE part and no conditions are true, it returns NULL.*/

/*Types of CASE Statement
There are two forms of CASE statement in MS SQL Server:

Simple CASE Statement
Searched CASE Statement*/

--Example
select * from batch35;
--simple
SELECT tname,tdesignation, salary,
CASE tdesignation 
    WHEN 'Developer' THEN 'CGVAK DEVELOPER DEPARTMENT'  
    WHEN 'Tester' THEN 'CGVAK TESTER DEPARTMENT'  
    WHEN 'HR' THEN 'CGVAK HR DEPARTMENT'  
    ELSE 'CGVAK LEAD DEPARTMENT'  
END AS Department  
FROM batch35;  

--searched
SELECT tname,tdesignation,salary,
CASE
    WHEN salary >= 30000 THEN 'Senior Employee'
    WHEN salary >= 20000 THEN 'Junior Employee'
    ELSE 'Trainee'
END AS 'Employee Details'
FROM batch35;

---------------------------------------------------------
/*Introduction SQL Server MERGE Statement
Suppose, you have two table called source and target tables, and you need to update the 
target table based on the values matched from the source table. There are three cases:

The source table has some rows that do not exist in the target table.
In this case, you need to insert rows that are in the source table into the target table.

The target table has some rows that do not exist in the source table. 
In this case, you need to delete rows from the target table.

The source table has some rows with the same keys as the rows in the target table. 
However, these rows have different values in the non-key columns. 
In this case, you need to update the rows in the target table with the values coming from the source table.*/

/*If you use the INSERT, UPDATE, and DELETE statement individually, you have to construct three separate statements to update the data to the target table with the matching rows from the source table.

However, SQL Server provides the MERGE statement that allows you to perform three actions at the same time. 

The following shows the syntax of the MERGE statement:*/

/*
MERGE target_table USING source_table
ON merge_condition
WHEN MATCHED
    THEN update_statement
WHEN NOT MATCHED
    THEN insert_statement
WHEN NOT MATCHED BY SOURCE
    THEN DELETE;
	*/

select * into onlinecustomersbackup from onlinecustomers where customerid<=3;
select * from onlinecustomersbackup; --TARGET
select * from onlinecustomers; --SOURCE
--DROP TABLE onlinecustomersbackup;

UPDATE onlinecustomers set customername='Sam' where customerid=1;
delete from onlinecustomers where customerid=7;

MERGE onlinecustomersbackup t 
    USING onlinecustomers s
ON (s.customerid = t.customerid)
WHEN MATCHED
    THEN UPDATE SET 
        t.customername = s.customername,
        t.customercity = s.customercity,
		t.customermail = s.customermail
WHEN NOT MATCHED BY TARGET 
    THEN INSERT (customername,customercity,customermail)
         VALUES (s.customername,s.customercity,s.customermail)
WHEN NOT MATCHED BY SOURCE 
    THEN DELETE;

------------------------------------------------
/*What is a function in SQL Server?
A function in SQL Server is a subprogram that is used to perform an action such as complex calculation and returns the result of the action as a value. 
There are two types of functions in SQL Server, such as

System Defined Function
User-Defined Function*/

/*Types of User-Defined Function:
In SQL Server, we can create three types of User-Defined Functions, such as

Scalar Valued Functions
Inline Table-Valued Functions
Multi-Statement Table-Valued Functions*/

-- 1) Scalar Valued Functions
/*The user-defined function which returns only a single value 
(scalar value) is known as the Scalar Valued Function. 
Scalar Value Functions in SQL Server may or may not have parameters 
that are optional but always return a single (scalar) value which is mandatory. 
The returned value which is return by the SQL Server Scalar Function can be 
of any data type, except text, ntext, image, cursor, and timestamp. */

--Example
CREATE FUNCTION cgvak.FN_SVF1(@X INT) --10
RETURNS INT -- integer - 100
AS
BEGIN
  RETURN @X * @X -- 10*10
END

--call the function
SELECT cgvak.FN_SVF1(10) as 'Result';

drop function dbo.FN_SVF1

--DATE DIFFERENCE
CREATE FUNCTION FN_CalculateAge
(
  @DOB DATE -- variable of date datatype
)
RETURNS INT -- integer value as the result
AS
BEGIN
  DECLARE @AGE INT
  SET @AGE = DATEDIFF(YEAR, @DOB, GETDATE())
  RETURN @AGE
END

SELECT dbo.FN_CalculateAge ('04/02/2004')AS AGE

--Scalar Valued Function in Select Clause
select * from orders2;
SELECT orderid,custid, dbo.FN_CalculateAge(orderdate) AS 'Order processed'
FROM Orders2;

--SQL Server Scalar Valued Function in Where Clause
SELECT orderid,custid, dbo.FN_CalculateAge(orderdate) AS 'Order processed'
FROM Orders2
WHERE dbo.FN_calculateAge(orderdate) > 10

--Table Creation
create table mcninvoices  
(  
    invoiceid int not null identity primary key,  
    vendorid int not null,  
    invoiceno varchar(15),  
    invoicetotal money,  
    paymenttotal money,  
    creadittotal money  
)  ;
insert into mcninvoices values (20,'e001',100,100,0.00) ; 
insert into mcninvoices values (21,'e002',200,200,0.00);  
insert into mcninvoices values (22,'e003',500,0.00,100) ; 
insert into mcninvoices values (23,'e004',1000,100,100) ; 
insert into mcninvoices values (24,'e005',1200,200,500) ; 
insert into mcninvoices values (20,'e007',150,100,0.00) ; 
insert into mcninvoices values (21,'e008',800,200,0.00) ; 
insert into mcninvoices values (22,'e009',900,0.00,100) ; 
insert into mcninvoices values (23,'e010',6000,100,100) ; 
insert into mcninvoices values (24,'e011',8200,200,500);
  
create table mcnvendors  
(  
    vendorid int,  
    vendorname varchar(15),  
    vendorcity varchar(15),  
    vendorstate varchar(15)  
) ;

insert into mcnvendors values (20,'vipendra','noida','up')  ;
insert into mcnvendors values (21,'deepak','lucknow','up') ; 
insert into mcnvendors values (22,'rahul','kanpur','up')  ;
insert into mcnvendors values (23,'malay','delhi','delhi') ; 
insert into mcnvendors values (24,'mayank','noida','up') ; 

select * from mcninvoices;
select * from mcnvendors;


--Scalar valued function for dbo.mcninvoices  table
CREATE FUNCTION fnbal_invoice()  
RETURNS MONEY  
BEGIN  
RETURN(SELECT SUM(invoicetotal-paymenttotal-creadittotal)  
        FROM dbo.mcninvoices)  
END

--SELECT SUM(invoicetotal-paymenttotal-creadittotal) as 'Result' ,invoicetotal-paymenttotal-creadittotal as 'Main'
--        FROM dbo.mcninvoices  group  by ROLLUP(invoicetotal-paymenttotal-creadittotal)

Print 'Balance amount is '+ 'Rs '+ convert(varchar,dbo.fnbal_invoice())
--SUM(invoicetotal-paymenttotal-creadittotal) = 19050-1200-1400 = 16450

SELECT orderdate,convert(varchar,orderdate,101),convert(varchar,orderdate,120),convert(varchar,orderdate,103) from orders2;


CREATE FUNCTION fun_totalsalary()    
RETURNS int  
BEGIN  
RETURN(SELECT sum(salary)  
        FROM batch35 
       )  
END

print 'Total salary is '+ convert(varchar,dbo.fun_totalsalary())

--Scalar valued function for dbo.mcnvendors  table
CREATE FUNCTION fnven_info  
(@vendorid int )  
RETURNS varchar(15)  
BEGIN  
    RETURN (SELECT vendorname FROM dbo.mcnvendors  
        WHERE vendorid=@vendorid)  
END

CREATE FUNCTION fn_custid() 
RETURNS int
BEGIN  
    RETURN (SELECT customerid FROM onlinecustomers  
        WHERE customercity='new york')  
END

select * from dbo.mcnvendors where vendorname=dbo.fnven_info(20);

select * from orders1 where customerid=dbo.fn_custid();

select * from onlinecustomers;
select * from orders1;

-----------------------------------------------------------------
--Inline Table-Valued functions

/*What are Inline Table-Valued functions in SQL Server?

In the case of an Inline Table-Valued Function, 
the body of the function will have only a Single Select Statement 
prepared with the �RETURN� statement. 
And here, we need to specify the Return Type as TABLE by using 
the RETURNS TABLE statement. */

/*We specify TABLE as the Return Type instead of any scalar data type.
The function body is not closed between BEGIN and END blocks. 
This is because the function is going to return a single select statement.
The structure of the Table that is going to be returned is determined by the select statement used in the function.
*/

select * from onlinecustomers;
--Create a function that accepts student id as input and returns that student details from the table.
CREATE FUNCTION FN_GetonlinecustomersByID
(
  @ID INT
)
RETURNS TABLE
AS
RETURN (SELECT * FROM onlinecustomers WHERE customerid = @ID)

SELECT * FROM FN_GetonlinecustomersByID(2)

--Create a function to accept branch name as input and returns the list of students who belongs to that branch.

CREATE FUNCTION FN_GetonlinecustomersByCity
(
  @city VARCHAR(50)
)
RETURNS TABLE
AS
RETURN (SELECT * FROM onlinecustomers WHERE CustomerCity = @city)

SELECT * FROM FN_GetonlinecustomersByCity('New York')

select * from Batch35;

CREATE FUNCTION FN_GetTraineesByDepartment
(
  @designation VARCHAR(50)
)
RETURNS TABLE
AS
RETURN (SELECT * FROM Batch35 WHERE TDesignation = @designation)

select * from FN_GetTraineesByDepartment('Designer');

/*The Inline Table-Valued function in SQL Server can be used to 
achieve the functionalities of parameterized views, 
and the table returned by the inline table-valued function in SQL 
Server can also be used in joins with other tables.*/

--Inline Table-Valued Function with JOINs in SQL Server

--Let�s first create an Inline Table-Valued Function that returns the Employees by Gender from the Employees table.

select * from Employees;

CREATE FUNCTION FN_GetEmployeessByGender
(
  @Gender VARCHAR(50)
)
RETURNS TABLE
AS
RETURN (SELECT ID, Name, Gender FROM Employee1 WHERE Gender = @Gender)

SELECT ID, Name, Gender FROM Employees WHERE Gender ='Male';

--Example: Table-valued Function Returning data From two Tables using Join in SQL Server
select * from departments;
select * from  employee;

CREATE FUNCTION FN_EmployeessByDesignation
(
  @Designation VARCHAR(50)
)
RETURNS TABLE
AS
RETURN (
    SELECT emp.EID, emp.EName, dept.Dept_Name 
    FROM employee emp
    JOIN departments dept on emp.EDID = dept.Dept_id
    WHERE Dept_name = 'Angular Development')

SELECT * FROM dbo.FN_EmployeessByDesignation('Angular Development');
select * from Employee;
select * from Departments;

select * from onlinecustomers;
select * from orders1;

ALTER FUNCTION FN_orderdetails
(
  @city varchar(25)
)
RETURNS TABLE
AS
RETURN (
		select oc.customerid,oc.customername,oc.customercity,oc.customermail,o.orderid,o.ordertotal,o.discountrate,o.orderdate
		from onlinecustomers oc
		inner join
		orders1 o
		on oc.customerid=o.customerid where oc.customercity=@city
		)

select * from FN_orderdetails('Chicago')

select * from onlinecustomers;



-----------------------------------------------------------
/*Multi-Statement Table-Valued Function in SQL Server

The Multi-Statement Table Valued Function in SQL Server is the same as the Inline Table-Valued Function means it is also going to returns a table as an output but with the following differences.

The Multi-Statement Table-Valued Function body can contain more than one statement. In Inline Table-Valued Function, it contains only a single Select statement prepared by the return statement.
In Multi-Statement Table-Valued Function, the structure of the table returned from the function is defined by us. But, in Inline Table-Valued Function, the structure of the table is defined by 
the Select statement that is going to return from the function body.*/

--Let�s write both Inline and Multi-Statement Table-Valued functions in SQL Server that return the following output.

--Using Inline Table-Valued function
CREATE FUNCTION ILTVF_GetWorker()
RETURNS TABLE
AS
RETURN (SELECT WORKER_ID,FIRST_NAME, Cast(JOINING_DATE AS Date) AS DOJ
        FROM Worker)

--Calling the Inline Table-Valued Function: 
SELECT * FROM ILTVF_GetWorker()

select * from worker;
-- Multi-statement Table Valued function:
CREATE FUNCTION MLTVF_GetWorker()
RETURNS @Table Table (ID int, NAME nvarchar(20), DOJ Date)
AS
BEGIN
  INSERT INTO @Table
    SELECT WORKER_ID,FIRST_NAME, Cast(JOINING_DATE AS Date) AS DOJ
    FROM Worker where first_name like 'V%';
  Return
End

SELECT * FROM MLTVF_GetWorker()

/*
What are the differences between Inline and Multi-Statement Table-Valued Functions in SQL Server?
In an Inline Table-Valued Function, the returns clause cannot define the structure of the table that the function is going to return whereas in the Multi-Statement Table-Valued Function the returns clause defines the structure of the table that the function is going to return.

The Inline Table-Valued Function cannot have BEGIN and END blocks whereas the Multi-Statement Table-Valued Function has the Begin and End blocks.

It is possible to update the underlying database table using the inline table-valued function but it is not possible to update the underlying database table using the multi-statement table-valued function.

Inline Table-Valued functions are better for performance than the Multi-Statement Table-Valued function. So, if the given task can be achieved using an Inline Table-Valued Function, then it is always preferred to use Inline Table-valued Function over the Multi-Statement Table-Valued function.

Reason For Better Performance: Internally SQL Server treats an Inline Table-Valued function much like a view and treats a Multi-Statement Table-Valued function as a stored procedure.*/

--Update underlying database table using the inline table-valued function in SQL Server

SELECT * FROM dbo.ILTVF_GetWorker()

--For the above function, Employee is the underlying database table.

UPDATE ILTVF_GetWorker() SET FIRST_NAME='Monika' WHERE WORKER_ID= 1

/*
What is the Difference Between Functions and Procedures in SQL Server?

A function must return a value, it is mandatory whereas a procedure returning a value is optional.

The procedure can have parameters of both input and output whereas a function can have only input parameters.

In a procedure, we can perform Select. Update, Insert and Delete operations whereas function can only be used to perform select operations. 
It cannot be used to perform Insert, Update, and Delete operations that can change the state of the database.

A procedure provides the options to perform Transaction Management, Error Handling, etc whereas these operations are not possible in a function.

We call a procedure using EXECUTE/ EXEC command whereas a function is called by using SELECT command only.

From a procedure, we can call another procedure or a function whereas from a function we can call another function but not a procedure.

User-Defined Functions can be used in the SQL statements anywhere in the WHERE/HAVING/SELECT section where as Stored procedures cannot be.*/

----------------------------------------------------------------------
/*In 1970's the product called 'SEQUEL', structured English query language, developed by IBM and later SEQUEL was renamed to 'SQL' which stands for Structured Query Language.

In 1986, SQL was approved by ANSI (American national Standards Institute) and in 1987, it was approved by ISO (International Standards Organization).

SQL is a structure query language which is a common database language for all RDBMS products. Different RDBMS product vendors have developed their own database language by extending SQL for their own RDBMS products.

T-SQL stands for Transact Structure Query Language which is a Microsoft product and is an extension of SQL Language.

Example
MS SQL Server - SQL\T-SQL

ORACLE - SQL\PL-SQL*/

--STORED PROCEDURES

--The MS SQL Server Stored procedure is used to save time to write code again and again 
--by storing the same in database and also get the required output by passing parameters.

/*A stored procedure is a group of one or more pre-compiled SQL statements into a logical unit.
 It is stored as an object inside the database server. 
 It is a subroutine or a subprogram in the common computing language that has been created and stored in the database. 
 Each procedure in SQL Server always contains a name, parameter lists, and Transact-SQL statements. 
 The SQL Database Server stores the stored procedures as named objects. 

SYNTAX:
CREATE PROCEDURE [schema_name].procedure_name  
                @parameter_name data_type,   
                ....   
                parameter_name data_type  
AS  
   BEGIN  
      -- SQL statements  
      -- SELECT, INSERT, UPDATE, or DELETE statement  
   END  */

--SQL Server builds an execution plan when the stored procedure is called the first time and stores them in the cache memory. 
--The plan is reused by SQL Server in subsequent executions of the stored procedure, allowing it to run quickly and efficiently.

/*Features of Stored Procedures in SQL Server
The following are the features of stored procedure in SQL Server:

Reduced Traffic: A stored procedure reduces network traffic between the application and the database server, resulting in increased performance. 
It is because instead of sending several SQL statements, the application only needs to send the name of the stored procedure and its parameters.

Stronger Security: The procedure is always secure because it manages which processes and activities we can perform. 
It removes the need for permissions to be granted at the database object level and simplifies the security layers.

Reusable: Stored procedures are reusable. It reduces code inconsistency, prevents unnecessary rewrites of the same code, 
and makes the code transparent to all applications or users.

Easy Maintenance: The procedures are easier to maintain without restarting or deploying the application.

Improved Performance: Stored Procedure increases the application performance. 
Once we create the stored procedures and compile them the first time, 
it creates an execution plan reused for subsequent executions. 
The procedure is usually processed quicker because the query processor does not have to create a new plan.

Types of Stored Procedures
SQL Server categorizes the stored procedures mainly in two types:
User-defined Stored Procedures
System Stored Procedures*/

--Example:
select * from onlinecustomers;

CREATE PROCEDURE sp_onlinecustomers 
AS  
BEGIN  
    SELECT customerid,customername,customercity 
	FROM onlinecustomers 
    ORDER BY customercity desc;  
END;   

exec sp_onlinecustomers;

/*SET NOCOUNT ON in Stored Procedure
In some cases, we use the SET NOCOUNT ON statement in the stored procedure. 
This statement prevents the message that displays the number of rows affected by SQL queries from being shown. 
NOCOUNT denotes that the count is turned off. 
It means that if SET NOCOUNT ON is set, no message would appear indicating the number of rows affected.*/

SELECT * FROM sys.procedures;  

--Input Parameters in Stored Procedure

CREATE PROCEDURE sp_customercity (@city VARCHAR(50))  
AS  
BEGIN   
  SELECT customerid,customername,customercity 
	FROM onlinecustomers 
    WHERE customercity=@city;  
END 

exec sp_customercity @city='New York';
--or
exec sp_customercity 'New York';

--Output Parameters in Stored Procedure
select * from orders1;
SELECT sum(ordertotal) FROM orders1;
CREATE PROCEDURE sp_ordertotal (@ordertotal INT OUTPUT)  --100
AS  
BEGIN  
    SELECT @ordertotal = sum(ordertotal) FROM orders1;  
END;  

--int add(int a)
--{
--return a;
--}
--void main()
--{
--int res=add(10);
--cout<<res;
--}

-- Declare an Int Variable that corresponds to the Output parameter in SP  

DECLARE @Total INT   
  
-- Don't forget to use the keyword OUTPUT  
EXEC sp_ordertotal @Total OUTPUT  
  
-- Print the result  
PRINT @Total  

CREATE PROCEDURE sp_name_city @name varchar(30), @city varchar(30)
AS
SELECT * FROM onlinecustomers WHERE customername=@name OR customercity=@city

EXEC sp_name_city 'Stella', 'New York'
--or
EXEC sp_name_city @name='Edward',@city= 'Phoenix'

--Temporary Stored Procedure
--We can create temporary procedures in the same way as we can create temporary tables.
-- The tempdb database is used to create these procedures. 
--We can divide the temporary procedures into two types:

--Local Temporary Stored Procedures
--Global Temporary Procedures.

CREATE PROCEDURE #Temp  
AS  
BEGIN  
PRINT 'Local temp procedure'  
END  

exec #Temp 
CREATE PROCEDURE ##TEMP  
AS  
BEGIN  
PRINT 'Global temp procedure'  
END  

exec ##Temp 

CREATE TABLE ##GlobalTemp
(
 UserID int,
 Name varchar(50), 
 Address varchar(150)
);

CREATE TABLE #LocalTemp
(
 UserID int,
 Name varchar(50), 
 Address varchar(150)
);

/*Disadvantages of Stored Procedures
The following are the limitations of stored procedures in SQL Server:

Debugging: Since debugging stored procedures is never simple, it is not advised to write and execute complex business logic using them. As a result, if we will not handle it properly, it can result in a failure.

Dependency: As we know, professional DBAs and database developers handle vast data sets in large organizations. And the application developers must depend on them because any minor changes must be referred to a DBA, who can fix bugs in existing procedures or build new ones.

Expensive: Stored procedures are costly to manage in terms of DBAs because organizations would have to pay extra costs for specialist DBAs. A DBA is much more qualified to handle complex database procedures.

Specific to a Vendor: Stored procedures written in one platform cannot run on another. Since procedures written in Oracle are more complicated, we will need to rewrite the entire procedure for SQL Server.
*/

-----------------------------------------------
--STORED PROCEDURE EXAMPLES
-- Create a Procedure with table variables
CREATE PROCEDURE sp_AddTwoNumbers(@no1 INT, @no2 INT)
AS
BEGIN
  --SET NOCOUNT ON; 
  DECLARE @Result INT
  SET @Result = @no1 + @no2
  PRINT 'RESULT IS: '+ CAST(@Result AS VARCHAR)
END
GO
-- Calling the procedure:
EXECUTE sp_AddTwoNumbers 10, 20
-- OR 
EXECUTE sp_AddTwoNumbers @no1=10, @no2=20
--OR
EXEC sp_AddTwoNumbers @no1=10, @no2=20
EXEC sp_AddTwoNumbers 10, 20
--OR
sp_AddTwoNumbers @no1=10, @no2=20
sp_AddTwoNumbers 10, 20
-- OR calling the procedure by declaring two variables as shown below

DECLARE @num1 INT, @num2 INt
SET @num1 = 10
SET @num2 = 20
EXECUTE sp_AddTwoNumbers @num1, @num2

-- Create a Procedure for Update
select * from batch35;

ALTER PROCEDURE sp_UpdateBatch35byID
(
  @Name VARCHAR(50), 
  @Salary INT,
  @Dept VARCHAR(50)
)
AS
BEGIN
	SET NOCOUNT ON;
	UPDATE Batch35 SET 
      TName = @Name, 
      TDesignation = @Dept
  WHERE salary=@salary;
END

-- Executing the Procedure
-- If you are not specifying the Parameter Names then the order is important
EXECUTE sp_UpdateBatch35byID 'John',40000, 'HR'

select * from Batch35;

--Procedure with input and output parameters
CREATE PROCEDURE sp_GetResult
  @No1 INT,
  @No2 INT,
  @Result INT OUTPUT
AS
BEGIN
  SET @Result = @No1 + @No2
END

-- To Execute Procedure
DECLARE @Res INT
EXECUTE sp_GetResult 10, 20, @Res OUTPUT
PRINT @Res

create table T_HR
(
Tid int,
TName varchar(20),
TDesignation varchar(20),
Salary int
);

select TId,TName,TDesignation,Salary from batch35;

--CREATE PROCEDURE FOR INSERT
ALTER PROCEDURE sp_InsertStoredProcedure
	@des VARCHAR(50)
AS
BEGIN
	SET NOCOUNT ON;
	INSERT INTO T_HR(TId,TName,TDesignation,Salary)
	                   SELECT TId,TName,TDesignation,Salary
			   FROM batch35
			   WHERE TDesignation=@des;
			   select * from T_HR;
			   --ALTER PROCEDURE AND TRY WITH DELETE
END

exec sp_InsertStoredProcedure 'HR'
drop table t_hr;

--PROCEDURE WITH IF THEN
ALTER PROCEDURE sp_conditional
AS
BEGIN
    DECLARE @x INT = 100, @y INT = 20;

    IF (@x > 0)
    BEGIN
        IF (@x > @y)
		BEGIN
            PRINT 'IF PART';
			select * from batch35;
			END
        ELSE
		BEGIN
            PRINT 'ELSE PART';
			select * from t_hr;
			END
    END			
END

exec sp_conditional

select * from batch35;

CREATE PROCEDURE sp_trainees35_cond
@empid INT
AS
BEGIN
    IF (@empid  > 0)
    BEGIN
        IF (@empid  > 7)
            select * from batch35 where tid=@empid;
        ELSE
            PRINT 'Record no found';
    END			
END

EXEC sp_trainees35_cond 9

----PROCEDURE WITH IF THEN on table Trainees28
ALTER PROCEDURE sp_Name_Finder
( @name varchar(50) )
AS
BEGIN
  IF((SELECT tname FROM batch35 
  WHERE tname = @name) = @name) -- Harsha=Harsha
    BEGIN
	--Print 'The Trainee is: '+@name 
	select * from batch35 where tname = @name; --Harsha
    END
   ELSE
    BEGIN
	Print 'The Trainee '+@name+' is not present'
    END
END

exec sp_Name_Finder 'Harshan';

EXEC sp_helptext 'sp_Name_Finder'

--Procedure using case statement
select * from batch35;

ALTER PROCEDURE sp_case
AS
BEGIN
SELECT tid,tname,tdesignation,
CASE tdesignation
  WHEN 'HR' THEN 'HR'
  WHEN 'Developer' THEN 'Developer'
  WHEN 'Designer' THEN 'Designer'
  WHEN 'Tester' THEN 'Tester'
END AS 'Department'
FROM batch35;
END;

exec sp_case;

EXEC sp_helptext 'sp_case'
------------------------------------------
--Table variable is a type of local variable that used to store data temporarily, similar to the temp table in SQL Server. 
--Tempdb database is used to store table variables.

--Table variables are kinds of variables that allow you to hold rows of data, 
--which are similar to temporary tables.

/*The scope of table variables
Similar to local variables, table variables are out of scope at the end of the batch.
If you define a table variable in a stored procedure or user-defined function, 
the table variable will no longer exist after the stored procedure or user-defined function exits.*/

--To declare a table variable, you use the DECLARE statement as follows:
--Note that you need to execute the whole batch or you will get an error:

DECLARE @department TABLE (
    empname VARCHAR(25),
    salary int,
	designation VARCHAR(25)
);
INSERT INTO @department
select Tname,salary,Tdesignation from batch35;
select * from @department;

/*you have to define the structure of the table variable during the declaration. 
Unlike a regular or temporary table, 
you cannot alter the structure of the table variables after they are declared.*/

/*Performance of table variables
Using table variables in a stored procedure results in fewer recompilations than using a temporary table.
In addition, a table variable use fewer resources than a temporary table with less locking and logging overhead.
Similar to the temporary table, the table variables do live in the tempdb database, not in the memory.*/

DECLARE @WeekDays TABLE (Number INT, Day VARCHAR(40), Name VARCHAR(40));
INSERT INTO @WeekDays
VALUES
(1, 'Mon', 'Monday'),
(2, 'Tue', 'Tuesday'),
(3, 'Wed', 'Wednesday'),
(4, 'Thu', 'Thursday'),
(5, 'Fri', 'Friday'),
(6, 'Sat', 'Saturday'),
(7, 'Sun', 'Sunday');
DELETE @WeekDays WHERE Number=7;
SELECT * FROM @WeekDays;
UPDATE @WeekDays SET Name='Saturday is a holiday' WHERE Number=6 ;
SELECT * FROM @WeekDays;

---------------------------------------------------------------------
/*Temporary tables are tables that exist temporarily on the SQL Server.
SQL Server provided two ways to create temporary tables via SELECT INTO and CREATE TABLE statements.

Create temporary tables using SELECT INTO statement*/

SELECT
   Tname,salary,Tdesignation
--INTO ##Salary --- local temporary table
INTO ##Salary --- global temporary table
FROM
    batch35
WHERE
    salary>=20000;

select * from #Salary;
select * from ##Salary;

--Create temporary tables using CREATE TABLE statement
select * from batch35;

CREATE TABLE #departmentHR (
    empid int primary key,
	empname varchar(25),
	department varchar(25)
	);

	INSERT INTO #departmentHR
	select Tid,Tname,Tdesignation from batch35 where Tdesignation='HR';

	select * from #departmentHR;

--However, if you open another connection and try the query above query, you will get the an error.
--This is because the temporary tables are only accessible within the session that created them.

/*Global temporary tables
Sometimes, you may want to create a temporary table that is accessible across connections. 
In this case, you can use global temporary tables.*/

CREATE TABLE ##departmentDeveloper (
    empid int primary key,
	empname varchar(25),
	department varchar(25)
	);
select * from batch35;
	INSERT INTO ##departmentDeveloper
	select Tid,Tname,Tdesignation from batch35 where Tdesignation='Developer';

	select * from ##departmentDeveloper;

/*Dropping temporary tables
Automatic removal
SQL Server drops a temporary table automatically when you close the connection that created it.

SQL Server drops a global temporary table once the connection that created it closed and the queries against this table from other connections completes.

Manual Deletion
From the connection in which the temporary table created, you can manually remove the temporary table by using the DROP TABLE statement.*/

DROP TABLE #departmentHR;
DROP TABLE ##departmentDeveloper;

-------------------------------------------
/*A SUBQUERY is a SQL query within a SQL statement.
 A subquery can be part of a SELECT, INSERT, UPDATE or DELETE statement and is itself always a SELECT query. 
 It is also possible for a subquery to have another subquery within it. 
 A subquery within a subquery is called a NESTED SUBQUERY and the phenomenon is called NESTING. 
 SQL Server supports 32 levels of nesting i.e. 32 subqueries in a statement. 
 A SUBQUERY is also called an INNER QUERY or INNER SELECT and the main SQL statement 
 of which it is a part and which it feeds with data is called the OUTER QUERY or MAIN QUERY.*/

select * from onlinecustomers;
select * from orders1;
select * from sales;
select * from batch35;

 --SQL Server SUBQUERY �  WHERE subquery example
 --SELECT select_list FROM table_name WHERE = VALUE;
 --SELECT select_list FROM table_name WHERE (subquery);
SELECT customerid,orderid, orderdate,ordertotal
FROM orders1
WHERE customerid IN (3,4);

SELECT customerid,orderid, orderdate,ordertotal
FROM orders1
WHERE customerid IN
(SELECT customerid FROM onlinecustomers WHERE customercity in ('New york','Phoenix'))--(3,4)
ORDER BY ordertotal DESC;

SELECT *   
    FROM sales
    WHERE salestotal IN (SELECT salestotal   
    FROM sales   
    WHERE salestotal>400); 

--SQL Server SUBQUERY �  SELECT subquery example

SELECT Customername,
       ordertotal = (SELECT COUNT(O.orderid)
                       FROM Orders1 O
                      WHERE O.CustomerId = C.CustomerId)
  FROM onlinecustomers C;

select * from onlinecustomers;
select * from orders1;

SELECT Customername,
       ordertotal = (SELECT sum(O.ordertotal)
                       FROM Orders1 O
                      WHERE O.CustomerId = C.CustomerId)
  FROM onlinecustomers C;

select * from onlinecustomers;
select * from orders1;

insert into orders1(customerid,ordertotal,discountrate,orderdate) values(3,200,10.5,'2019-08-10')

--SQL Server SUBQUERY �  FROM subquery example
--Find all customers whose ordertotal is greater than the average ordertotal.

select o.customerid,o.orderid,o.ordertotal from
(select avg(ordertotal) as averageOrdertotal from orders1) as o1, orders1 as o
where o.ordertotal>o1.averageOrdertotal;

select * from orders1;

select o.customerid,o.orderid,o.ordertotal,CustomerName = (select customername from onlinecustomers oc where oc.customerid=o.customerid) from
(select avg(ordertotal) as averageOrdertotal from orders1) as o1, orders1 as o
where o.ordertotal>o1.averageOrdertotal;

--Subqueries with the INSERT Statement
create table customersordersbackup
(
customerid int,
customername varchar(25),
customercity varchar(25),
customermail varchar(25),
);

INSERT INTO customersordersbackup 
   SELECT customerid,customername,customercity,customermail FROM onlinecustomers   
   WHERE customerid IN (SELECT customerid
   FROM orders1 where ordertotal >600); --(3,5)

select * from customersordersbackup;

truncate table customersordersbackup;

select * from orders1;

--Subqueries with the UPDATE Statement

   UPDATE orders1  
   SET discountrate = discountrate+(discountrate * 0.25)   
   WHERE customerid IN (SELECT customerid FROM onlinecustomers  
      WHERE customercity IN('Chicago','New York'));  

	select * from onlinecustomers;
	select * from orders1;

--Subqueries with the DELETE Statement

	DELETE FROM orders1   
	WHERE customerid IN (SELECT customerid FROM onlinecustomers  
      WHERE customercity IN('Chicago','New York'));  

INSERT INTO [dbo].[orders1]([customerid],[ordertotal],[discountrate],[orderdate]) VALUES (7,912.55,13.74,CAST('15-Sep-2019' AS DATETIME))
INSERT INTO [dbo].[orders1]([customerid],[ordertotal],[discountrate],[orderdate]) VALUES (3,418.24,14.53,CAST('28-May-2019' AS DATETIME))

--Subquery
--When a query is included inside another query, the Outer query is known as Main Query, and Inner query is known as Subquery.
--Nested Query �
--In Nested Query,  Inner query runs first, and only once. 
--Outer query is executed with result from Inner query.
--Hence, Inner query is used in execution of Outer query.

--There are mainly two types of nested queries:

/*Independent Nested Queries: In independent nested queries, query execution starts from innermost query to outermost queries. 
The execution of inner query is independent of outer query, but the result of inner query is used in execution of outer query.
Various operators like IN, NOT IN, ANY, ALL etc are used in writing independent nested queries.*/ --(3,7)

--Find details of customers who have ordered.(simple subquery)
SELECT * FROM onlineCustomers WHERE 
CustomerID IN (SELECT CustomerID FROM Orders1);

--If we want to find out customers who did not order,it can be done as:(subquery using NOT IN)

Select * from onlinecustomers where customerid NOT IN
(SELECT customerid from orders1);

--Nested query

--If we want to find out the sales details of customers who are either from �Chicago� or �New York�, it can be done as:
select * from onlinecustomers;
select * from orders1;
select * from sales;

Select salesid,orderid,salestotal,CustomerID = (select customerid from orders1 o where o.orderid=s.orderid) from sales s where orderid IN
(Select orderid from orders1 where customerid IN  -- (3)
(SELECT customerid from onlinecustomers where CustomerCity='Los Angeles'));-- (5)

--ANY ALL OPERATORS
--ANY means that the condition will be true if the operation is true for any of the values in the range.
--ALL means that the condition will be true only if the operation is true for all values in the range. 
select * from onlinecustomers;
select * from orders1;
select * from sales;

SELECT customerid,customername,customercity,customermail FROM onlinecustomers 
WHERE customerid = All (SELECT customerid FROM orders1 where customerid in (3,4,5));

SELECT customerid,customername,customercity,customermail FROM onlinecustomers 
WHERE customerid = Any (SELECT customerid FROM orders1 where customerid in (3,4,5));

SELECT * , OrderID = (select orderid from orders1 o where o.customerid=oc.customerid) -- 3,4,5
FROM onlinecustomers oc
WHERE customerid > Any (SELECT customerid
                       FROM orders1
                       WHERE orderid<5); -- 4,5,7
					   
SELECT * , OrderID = (select orderid from orders1 o where o.customerid=oc.customerid)
FROM onlinecustomers oc
WHERE customerid > All (SELECT customerid
                       FROM orders1
                       WHERE orderid<5);
					 
/*Correlated Query �
In Correlated Query,  Outer query executes first and for every Outer query row Inner query is executed. 
Hence, Inner query uses values from Outer query.*/

--Find details of customers who have ordered.(correlated subquery)
SELECT * FROM onlineCustomers where 
EXISTS (SELECT CustomerID FROM Orders1 
WHERE Orders1.CustomerID=onlineCustomers.CustomerID);

SELECT * FROM onlineCustomers where 
NOT EXISTS (SELECT CustomerID FROM Orders1 
WHERE Orders1.CustomerID=onlineCustomers.CustomerID);

----------------------------------Why do we need Exception Handling in SQL Server?
--Types of exceptions in SQL Server
--There are two types of exceptions in SQL Server. These are:

--System Defined Exceptions
--User-Defined Exceptions
--System Defined Exceptions: These are the exceptions that are generated by the system during the program execution. 
--The error messages are predefined in the system and the final user will see the predefined message on the console.
--User-Defined Exceptions: These are the exceptions that are thrown explicitly by the programmer. 
--The programmer can raise exceptions at any part of the SQL code according to the logic he has implemented in the program.

ALTER PROCEDURE spDivideTwoNumber(
@Number1 INT, 
@Number2 INT
)
AS
BEGIN
    DECLARE @Result INT
    SET @Result = 0
    SET @Result = @Number1 / @Number2
    PRINT 'RESULT IS :'+CAST(@Result AS VARCHAR)
END

EXEC spDivideTwoNumber 100, 0
spDivideTwoNumber 100, 5
EXEC spDivideTwoNumber @Number1=100, @Number2=5
spDivideTwoNumber @Number1=100, @Number2=5
EXECute spDivideTwoNumber 100, 5
EXECute spDivideTwoNumber @Number1=100, @Number2=5

EXEC spDivideTwoNumber 100, 0

--Exception Handling Using RAISERROR System Function in SQL Server:

ALTER PROCEDURE spDivideTwoNumber
@Number1 INT, 
@Number2 INT
AS
BEGIN
    DECLARE @Result INT
    SET @Result = 0
    IF(@Number2 = 0)
    BEGIN
         RAISERROR('Second Number Cannot be zero', 16, 7) --(MSG,SEVERITY,STATE)
    END
    ELSE
    BEGIN
        SET @Result = @Number1 / @Number2
        PRINT 'RESULT IS : '+ CAST(@Result AS VARCHAR)
    END
END

EXEC spDivideTwoNumber 100, 0

/*What is RaiseError System Function in SQL Server?
The RaiseError System defined Function in SQL Server takes 3 parameters as shown below. 
RAISERROR(�Error Message�, ErrorSeverity, ErrorState)

Error Message: The custom error message that you want to display whenever the exception is raised.
Error Severity: When we are returning any custom errors in SQL Server, we need to set the ErrorSeverity level as 16, which indicates this is a general error and this error can be corrected by the user. 
In our example, the error can be corrected by the user by giving a nonzero value for the second parameter.
Error State: The ErrorState is also an integer value between 1 and 255. 
The RAISERROR() function can only generate custom errors if you set the Error State value between 1 to 127.*/


--@@Error System Function in SQL Server:
--The @@Error system function returns a NON-ZERO value if there is an error, otherwise, ZERO indicates that the previous SQL statement was executed without any error. 

ALTER PROCEDURE spDivideTwoNumber
@Number1 INT, 
@Number2 INT
AS
BEGIN
  DECLARE @Result INT
  SET @Result = 0
  IF(@Number2 = 0)
  BEGIN
    RAISERROR('Second Number Cannot be zero',16,1)
  END
  ELSE
  BEGIN
    SET @Result = @Number1 / @Number2
  END
  IF(@@ERROR <> 0)
  BEGIN
    PRINT 'Error Occurred'
  END
  ELSE
  BEGIN
    PRINT 'RESULT IS :'+CAST(@Result AS VARCHAR)
  END
END

EXEC spDivideTwoNumber 100, 0

--EXAMPLE @@ERROR
select * from batch35;
 
UPDATE batch35 
    SET tid=12
    WHERE TDesignation='HR';  
IF @@ERROR = 547
    BEGIN
    PRINT N'A constraint violation occurred.';
    END
GO

select * from [cgvak].[Emp];

UPDATE [cgvak].[Emp] 
    SET empid=
    WHERE empname='Harsha';  

insert into [cgvak].[Emp] values(11,'Test Data','Developer','983562782');

--IF @@ERROR = 547
--    BEGIN
--    PRINT N'A constraint violation occurred.';
--    END
--GO

--Predefined Error Terms in SQL Server:
/*Whenever an error occurs under a program like dividing a number by zero, 
violation of primary key, 
violation of Check constraint, etc. 
the system displays an error message telling us the problem encountered in the code.
Every error that occurs in the program is associated with four attributes.

Error Number
Error Message
Severity Level
Error State
Example:
Message 8134 (Error Number), Level 16(SEVERITY Level), State 1 (state), Divide by Zero error encountered (Error Message)*/

/*
Error Number: The Error number is a unique identifier given for each and every error that occurs in SQL Server. This value will be below 50,000 for predefined errors and must be above or equals to 50,000 for errors defined by the user. 
While raising custom errors, if we don�t specify the error number, then by default it will set the Error Number as 50000.

Error Message: It is a piece of brief information describing the error that occurred which should be maxing from 2047 characters.

Severity Level: This tells about the importance of the error which can be ranging between 0 to 24. In which

0 to 9: are not serves which can be considered as information or status messages.
11 to 16:  Indicates these errors can be created by the user.
17 to 19: Indicates these are software errors that cannot be corrected by the user must be reported to the system administrator.
20 to 24: Indicates fatal errors and if these errors occur they can damage the system or database. So here the connection immediately terminates with the database.
State: It is an arbitrary value that is not that important can be ranging between 0 to 127. We use this whenever the same error has to occur in multiple places.

Note: We can find the information of all predefined errors under the table �Sys.Messages�*/

SELECT * FROM SYS.messages where message_id=2627;
---------------------------------------------------------------
--How to Raise Errors Explicitly in SQL Server?

--Example: Raise Error using RAISERROR statement in SQL Server.

ALTER PROCEDURE spDivideBy1(@No1 INT, @No2 INT)
AS
BEGIN
  DECLARE @Result INT
  SET @Result = 0
  BEGIN TRY
    IF @No2 = 1
    RAISERROR ('Test Error', 16, 1) -- ERROR NUMBER IS 50000 BY DEFAULT
    SET @Result = @No1 / @No2
    PRINT 'THE RESULT IS: '+CAST(@Result AS VARCHAR)
  END TRY
  BEGIN CATCH
    PRINT ERROR_NUMBER()
    PRINT ERROR_MESSAGE()
    PRINT ERROR_SEVERITY()
    PRINT ERROR_STATE()
  END CATCH
END

 EXEC spDivideBy1 10, 0 
 EXEC spDivideBy1 10, 1
 EXEC spDivideBy1 10, 10

 --Example: Raise Error using throw statement in SQL Server.

CREATE PROCEDURE spDivideBy2(@No1 INT, @No2 INT)
AS
BEGIN
  DECLARE @Result INT
  SET @Result = 0
  BEGIN TRY
    IF @No2 = 1
    THROW 50001,'DIVISOR CANNOT BE ONE', 1
    SET @Result = @No1 / @No2
    PRINT 'THE RESULT IS: '+CAST(@Result AS VARCHAR)
  END TRY
  BEGIN CATCH
    PRINT ERROR_NUMBER()
    PRINT ERROR_MESSAGE()
    PRINT ERROR_SEVERITY()
    PRINT ERROR_STATE()
  END CATCH
END

ALTER PROCEDURE spDivideBy2Throw(@No1 INT, @No2 INT)
AS
BEGIN
  DECLARE @Result INT
  SET @Result = 0
    IF @No2 = 0
	--RAISERROR ('DIVISOR CANNOT BE ONE', 16, 1)
    THROW 50001,'DIVISOR CANNOT BE ZERO', 1
    SET @Result = @No1 / @No2
    PRINT 'THE RESULT IS: '+CAST(@Result AS VARCHAR)
END

EXEC spDivideBy2 10, 1
EXEC spDivideBy2Throw 10, 0
/*
What is the difference between the RAISERROR function and the throw statement in SQL Server?

If we use any of the two statements in a program for raising a custom error without try and catch blocks, 
the RAISERROR statement after raising the error will still continue the execution of the program 
whereas the throw statement will terminate the program abnormally on that line. 
But if they are used under try block both will behave in the same way that it will jump directly 
to catch block from where the error got raised.

The RAISERROR statement will give an option of specifying the ERROR SEVERITY Level of the error message 
whereas we don�t have this option in the case of the throw statement where all error messages will have a default  ERROR SEVERITY level as 16.

In the case of RAISERROR, there is a chance of recording the error message into the server log file by using 
the with log option whereas we cannot do this in case of a throw statement. 

In the case of throw, we need to specify both the errorid and error message to raise the error 
whereas in the case of RAISERROR we can specify either id or message. 
If the id is not specified default error id is 50000 but 
if we want to specify only the error id first we need to add the error message 
in the sysmessage table by specifying a unique id to the table.*/

/*
OPTIONS WITH RAISERROR STATEMENT:
With Log: By using this option in the RAISERROR statement we can record the error message in the SQL Server log file 
so that if the errors are fatal database administrator can take care of fixing those errors. 
If the severity of the error is greater than 20 specifying the With Log option is mandatory. 
To test this ALTER the procedure spDivideBy1 by changing the raiserror statement as following

RAISERROR (�DIVISOR CANNOT BE ONE�, 16, 1) WITH LOG*/

EXEC sp_addmessage 
    @msgnum = 50001, 
    @severity = 16, 
    @msgtext = N'DIVISOR CANNOT BE ONE', 
    @lang = 'us_english', 
    @replace = 'replace';

SELECT * FROM SYS.messages where message_id=2627;
EXEC sp_altermessage 50001, 'WITH_LOG', 'true';

ALTER PROCEDURE spDivideByONE(@No1 INT, @No2 INT)
AS
BEGIN
  DECLARE @Result INT = 0;
  BEGIN TRY
    IF @No2 = 1
      RAISERROR(50001, 19, 1) WITH LOG -- Will log now, because of sp_altermessage
    
    SET @Result = @No1 / @No2;
    PRINT 'THE RESULT IS: ' + CAST(@Result AS VARCHAR);
  END TRY
  BEGIN CATCH
    PRINT ERROR_NUMBER();
    PRINT ERROR_MESSAGE();
    PRINT ERROR_SEVERITY();
    PRINT ERROR_STATE();
  END CATCH
END

EXEC spDivideByONE 100, 1;

EXEC xp_readerrorlog 0, 1, N'DIVISOR CANNOT BE ONE';


--CHECK IN MANAGEMENT-SQL SERVER LOGS
---------------------------------------------------------------
--EXAMPLES

--LOGIN

create table Login
(
Username varchar(25) Primary key,
Password varchar(25)
)

select * from Login


ALTER PROCEDURE InsertRecord @Username nchar(20), @Password nchar(20)
AS
BEGIN
	INSERT INTO [dbo].[Login](Username, Password)
	VALUES(@Username, @Password)
END

EXEC InsertRecord 'Sam', 'sam@123'

ALTER PROCEDURE InsertRecord @Username nchar(20), @Password nchar(20)
AS
BEGIN
	BEGIN TRY
		INSERT INTO [dbo].[Login](Username, Password)
		VALUES(@Username, @Password)
	END TRY

	BEGIN CATCH
		PRINT('The username is already taken. Try another one')
	END CATCH
END

-------------

--ONLINECUSTOMERS
CREATE PROCEDURE FindCustomer @CustomerID int
AS
BEGIN
	IF EXISTS(SELECT * FROM onlinecustomers where [CustomerID]=@CustomerID)
		PRINT('Customer is present')
	ELSE
		THROW 50001,'Error! No customer with this ID',1
	PRINT('Thank You')
END

EXEC FindCustomer 21

----------------
SELECT * FROM Department;

CREATE TABLE DB_Errors
         (ErrorID        INT IDENTITY(1, 1),
          UserName       VARCHAR(100),
          ErrorNumber    INT,
          ErrorState     INT,
          ErrorSeverity  INT,
          ErrorLine      INT,
          ErrorProcedure VARCHAR(MAX),
          ErrorMessage   VARCHAR(MAX),
          ErrorDateTime  DATETIME)

CREATE PROCEDURE sp_dep @did INT,@dname VARCHAR(25)
AS
  BEGIN TRY
    INSERT INTO Department
         SELECT
			@did,
			@dname
  END TRY
  BEGIN CATCH
    INSERT INTO dbo.DB_Errors
    VALUES
  (SUSER_SNAME(),
   ERROR_NUMBER(),
   ERROR_STATE(),
   ERROR_SEVERITY(),
   ERROR_LINE(),
   ERROR_PROCEDURE(),
   ERROR_MESSAGE(),
   GETDATE());
  END CATCH
GO
select * from Department;
EXEC sp_dep 105, 'Testing'

select * from DB_Errors;

--Varchar(10) - character excess exception
create table character
(
name varchar(10)
)
CREATE PROCEDURE sp_character @name VARCHAR(10)
AS
  BEGIN TRY
    INSERT INTO character
         SELECT
			@name
  END TRY
  BEGIN CATCH
    INSERT INTO dbo.DB_Errors
    VALUES
  (SUSER_SNAME(),
   ERROR_NUMBER(),
   ERROR_STATE(),
   ERROR_SEVERITY(),
   ERROR_LINE(),
   ERROR_PROCEDURE(),
   ERROR_MESSAGE(),
   GETDATE());
  END CATCH
GO

EXEC sp_character 'Paul Walker' --accept 10 characters

select * from character

insert into character values('Paul Walker') -- String or binary data would be truncated in table 'Trainees.dbo.character', column 'name'. Truncated value: 'Paul Walke'.

--num1=num2
CREATE PROCEDURE sp_equal
@Number1 INT, 
@Number2 INT
AS
BEGIN
    DECLARE @Result INT
    SET @Result = 1
    IF(@Number1 <> @Number2)
    BEGIN
         RAISERROR('Numbers are not equal', 16, 7) --(MSG,SEVERITY,STATE)
    END
    ELSE
    BEGIN
        SET @Result = @Number1 * @Number2
        PRINT 'RESULT IS : '+ CAST(@Result AS VARCHAR)
    END
END

exec sp_equal 2,1

--name like A%
ALTER PROCEDURE sp_name
@Name varchar(25)
AS
BEGIN
    IF(@Name not like 'A%')
    BEGIN
         THROW 50001,'Error! Not a valid name',1
    END
    ELSE
    BEGIN
        insert into character values (@Name)
		select * from character
    END
END

exec sp_name 'John'

select * from character

----
/*A transaction in SQL Server is a sequential group of statements or queries to perform single or multiple tasks in a database. 
Each transaction may have single read, write, update, or delete operations or a combination of all these operations. 
Each transaction must happen two things in SQL Server:
Either all modification is successful when the transaction is committed.
Or, all modifications are undone when the transaction is rollback.
A transaction cannot be successful until all of the operations in the set are completed. It means that if any argument fails, the transaction operation will fail.
Each transaction begins with the first executable SQL statement and ends when it finds a commit or rollback, either explicitly or implicitly. 
It uses the COMMIT or ROLLBACK statements explicitly, as well as implicitly when a DDL statement is used.*/

--Transaction Properties-ACID Properties
-------------------------------------------
/*Atomicity: This property ensures that all statements or operations included in the transaction must be performed successfully. 
Otherwise, the whole transaction will be aborted, and all operations are rolled back into their previous state when any operation is failed.
Consistency: This property ensures that the database changes state only when a transaction will be committed successfully. 
It is also responsible for protecting data from crashes.
Isolation: This property guarantees that all transactions are isolated from other transactions, meaning each operation in the transaction is operated independently. 
It also ensures that statements are transparent to each other.
Durability: This property guarantees that the result of committed transactions persists in the database permanently even if the system crashes or failed.*/

/*Transaction Modes in SQL Server
----------------------------------
There are three different transaction modes that SQL Server can use:
Auto-commit Transaction Mode: It is the SQL Server's default transaction mode. 
It will evaluate each SQL statement as a transaction, and the results are committed or rolled back accordingly. 
Thus the successful statements are immediately committed, while the failed statements are immediately rolled back.

Implicit Transaction Mode. This mode allows SQL Server to begin the implicit transaction for each DML statement, 
but it explicitly requires the use of commit or rollback commands at the end of the statements.

Explicit Transaction Mode: This mode is defined by the user that allows us to identify a transaction's beginning and ending points exactly. 
It will automatically abort in case of a fatal error.

Transaction Control
----------------------
The following are the commands used to control transactions:
BEGIN TRANSACTION: It is a command that indicates the beginning of each transaction.
COMMIT: It is a command used to save the changes permanently in the database.
ROLLBACK: It is a command used to cancel all modifications and goes into their previous state.
SAVEPOINT: This command creates points within groups of transactions that allow us to roll back only a portion of a transaction rather than the entire transaction.
RELEASE SAVEPOINT: It is used to remove an already existing SAVEPOINT.
SET TRANSACTION: This command gives a transaction a name, which can be used to make it read-only or read/write or assign it to a specific rollback segment.*/

CREATE TABLE Person (
    PersonID int PRIMARY KEY IDENTITY(1,1),
    LastName varchar(255),
    FirstName varchar(255),
    Address varchar(255),
    City varchar(255),
	Age INT
);

select * from Person;

INSERT INTO Person VALUES('Hayes', 'Corey','123  Wern Ddu Lane','LUSTLEIGH',23)
INSERT INTO Person VALUES('Macdonald','Charlie','23  Peachfield Road','CEFN EINION',45)
INSERT INTO Person VALUES('Frost','Emma','85  Kingsway North','HOLTON',26)
INSERT INTO Person VALUES('Thomas', 'Tom','59  Dover Road', 'WESTER GRUINARDS',51)
INSERT INTO Person VALUES('Baxter','Cameron','106  Newmarket Road','HAWTHORPE',46)
INSERT INTO Person VALUES('Townsend','Imogen ','100  Shannon Way','CHIPPENHAM',20)
INSERT INTO Person VALUES('Preston','Taylor','14  Pendwyallt Road','BURTON',19)
INSERT INTO Person VALUES('Townsend','Imogen ','100  Shannon Way','CHIPPENHAM',18)
INSERT INTO Person VALUES('Khan','Jacob','72  Ballifeary Road','BANCFFOSFELEN',11)

--IMPLICIT TRANSACTIONS

SET IMPLICIT_TRANSACTIONS ON 

UPDATE 
    Person 
SET 
    Lastname = 'S', 
    Firstname = 'Sammy' 
WHERE 
    PersonID = 2 

Rollback;

SELECT 
    IIF(@@OPTIONS & 2 = 2, 
    'Implicit Transaction Mode ON', 
    'Implicit Transaction Mode OFF'
    ) AS 'Transaction Mode' 

SELECT 
    @@TRANCOUNT AS OpenTransactions 
COMMIT TRAN 

SET IMPLICIT_TRANSACTIONS OFF

--EXPLICIT TRANSACTIONS
select * from Person;
--WITHOUT COMMIT
BEGIN TRAN
 
UPDATE Person 
SET    Lastname = 'L', 
        Firstname = 'Lucky' 
WHERE  PersonID = 1;

SELECT @@TRANCOUNT AS OpenTransactions --- To check whether the transaction is open (1 - open , 0 - close)

Rollback -- When the transaction is 1 you can still rollback

--WITH COMMIT
BEGIN TRAN
UPDATE Person 
SET    Lastname = 'L', 
        Firstname = 'Lucky' 
WHERE  PersonID = 1
SELECT @@TRANCOUNT AS OpenTransactions 
COMMIT TRAN 
SELECT @@TRANCOUNT AS OpenTransactions

select * from Person;

--ROLLBACK TRANSACTION
BEGIN TRAN
UPDATE Person 
SET    Lastname = 'Donald', 
        Firstname = 'Duck'  WHERE PersonID=2
 
SELECT * FROM Person WHERE PersonID=2 
ROLLBACK TRAN  
SELECT * FROM Person WHERE PersonID=2

--SAVEPOINT
BEGIN TRANSACTION 
INSERT INTO Person 
VALUES('Mouse', 'Mini','500 South Buena Vista Street, Burbank','California',43)
SAVE TRANSACTION InsertStatement
DELETE Person WHERE PersonID=9
SELECT * FROM Person 
ROLLBACK TRANSACTION InsertStatement
COMMIT

SELECT * FROM Person

--AUTO ROLLBACK
BEGIN TRAN
INSERT INTO Person 
VALUES('Bunny', 'Bugs','742 Evergreen Terrace','Springfield',54) -- success
    
UPDATE Person SET Age='MiddleAge' WHERE PersonID=7 -- fails
SELECT * FROM Person 
COMMIT TRAN

--MARKED TRANSACTIONS
BEGIN TRAN DeletePerson WITH MARK 'MarkedTransactionDescription' 
    DELETE Person WHERE PersonID BETWEEN 3 AND 4    
COMMIT TRAN DeletePerson

select * from Person

BEGIN TRAN Deletebatch35 WITH MARK 'MarkedTransactionDescription' 
    DELETE from batch35 WHERE empname='peter'
COMMIT TRAN Deletebatch35

--The logmarkhistory table stores details about each marked transactions that have been committed and it is placed in the msdb database.

SELECT * FROM msdb.dbo.logmarkhistory -- Options till version 2014 - To restore deleted files quickly based on the time logged in the logmarkhistory table

---------------------------------------------------------------------------------
create database sqltriggers1

use sqltriggers1
/*There are two types of triggers. They are as follows:

Instead of Triggers: The Instead Of triggers are going to be executed instead of the corresponding DML operations. 
That means instead of the DML operations such as Insert, Update, and Delete, the Instead Of triggers are going to be executed.

After Triggers: The After Triggers fires in SQL Server execute after the triggering action. 
That means once the DML statement (such as Insert, Update, and Delete) completes its execution, this trigger is going to be fired.

Types of Triggers in SQL Server:
There are four types of triggers available in SQL Server. They are as follows:

DML Triggers � Data Manipulation Language Triggers.
DDL Triggers � Data Definition Language Triggers
CLR triggers � Common Language Runtime Triggers (USING FRONT END PROGRAMMING LANGUAGE LIKE C#)
Logon triggers

What are DML Triggers in SQL Server?

As we know DML Stands for Data Manipulation Language and it provides Insert, Update and Delete statements to 
perform the respective operation on the database tables or view which will modify the data. 
The triggers which are executed automatically in response to DML events 
(such as Insert, Update, and Delete statements) are called DML Triggers.*/

-- Create Employee table
CREATE TABLE Employee
(
  Id int Primary Key,
  Name nvarchar(30),
  Salary int,
  Gender nvarchar(10),
  DepartmentId int
)
GO
-- Insert data into Employee table
INSERT INTO Employee VALUES (1,'John', 5000, 'Male', 3)
INSERT INTO Employee VALUES (2,'Jancy', 5400, 'Female', 2)
INSERT INTO Employee VALUES (3,'Andrew', 6500, 'Male', 1)
INSERT INTO Employee VALUES (4,'Sandra', 4700, 'Female', 2)
INSERT INTO Employee VALUES (5,'Jenny', 6600, 'Female', 3)

select * from Employee
truncate table Employee
--1)For/After Insert DML Trigger in SQL Server

CREATE TRIGGER trInsertEmployee 
ON Employee
FOR INSERT
AS
BEGIN
  PRINT 'YOU CANNOT PERFORM INSERT OPERATION'
  ROLLBACK TRANSACTION
END

--Let�s try to insert the following record into the employee table.
INSERT INTO Employee VALUES (6, 'Sam', 7600, 'Male', 1)

--When you try to execute the above Insert statement it gives you the below error. First, the INSERT statement is executed, 
--and then immediately this trigger fired and roll back the INSERT operation as well as print the message.

--2)For/After Update DML Trigger in SQL Server
update Employee set Name='John J' where id=1

CREATE TRIGGER trUpdateEmployee 
ON Employee
FOR UPDATE
AS
BEGIn
  PRINT 'YOU CANNOT PERFORM UPDATE OPERATION'
  ROLLBACK TRANSACTION
END

--Let�s try to update one record in the Employee table
update Employee set Name='John' where id=1
select * from Employee
--When you try to execute the above Update statement it will give you the following error. First, the UPDATE statement is executed, 
--and then immediately this trigger fired and roll back the UPDATE operation as well as print the message.

--3)For/After Delete DML Triggers in SQL Server

CREATE TRIGGER trDeleteEmployee 
ON Employee
FOR DELETE
AS
BEGIN
  PRINT 'YOU CANNOT PERFORM DELETE OPERATION'
  ROLLBACK TRANSACTION
END

--Let�s try to delete one record from the Employee table
DELETE FROM Employee WHERE Id = 1
--When we try to execute the above Delete statement, it gives us the below error. First, the DELETE statement is executed, 
--and then immediately this trigger fired and roll back the DELETE operation as well as print the message.

--4)For Insert/Update/Delete DML Trigger in SQL Server

DROP TRIGGER trDeleteEmployee
DROP TRIGGER trInsertEmployee
DROP TRIGGER trUpdateEmployee

CREATE TRIGGER trAllDMLOperationsOnEmployee 
ON Employee
FOR INSERT, UPDATE, DELETE
AS
BEGIN
  PRINT 'YOU CANNOT PERFORM DML OPERATION'
  ROLLBACK TRANSACTION
END

--5) Create a Trigger that will restrict all the DML operations on the Employee table on MONDAY only.

ALTER TRIGGER trAllDMLOperationsOnEmployee 
ON Employee
FOR INSERT, UPDATE, DELETE
AS
BEGIN
  IF DATEPART(DW,GETDATE())= 2
  BEGIN
    PRINT 'DML OPERATIONS ARE RESTRICTED ON MONDAY'
    ROLLBACK TRANSACTION
  END
END

--6) Create a Trigger that will restrict all the DML operations on the Employee table before 1 pm.

CREATE TRIGGER trAllDMLOperationsOnEmployee 
ON Employee
FOR INSERT, UPDATE, DELETE
AS
BEGIN
  IF DATEPART(HH,GETDATE()) > 11
  BEGIN
    PRINT 'INVALID TIME'
    ROLLBACK TRANSACTION
  END 
END

DROP TRIGGER trAllDMLOperationsOnEmployee 

DELETE FROM Employee WHERE Id = 1

select * from Employee

/*
Why do we need DML Triggers in SQL Server?
DML Triggers are used to enforce business rules and data integrity. These triggers are very much similar to constraints in the way they enforce integrity. 
So, with the help of DML Triggers, we can enforce data integrity which cannot be done with the help of constraints that is comparing values with values of another table, etc.*/

--7) Understanding the INSERTED Table in SQL Server:

CREATE TRIGGER trInsertEmployee 
ON Employee
FOR INSERT
AS
BEGIN
  SELECT * FROM INSERTED
END

--Let�s Insert one record into the Employee table
select * from Employee;
INSERT INTO Employee VALUES (7, 'Peter', 7700, 'Male', 2);

/*So when we execute the above insert statement, the data is inserted as expected in the Employee table 
along with a copy of the inserted new data also available in the Inserted table. So, we get the following output. 
Please note, the structure of the Inserted table is exactly the same as the structure of the Employee table.*/

/*When we add a new row into the Employee table a copy of the row will also be made into the INSERTED table which only a trigger can access.
 We cannot access this table outside the context of the trigger. */

 --8) Deleted Table in SQL Server

 CREATE TRIGGER trDeleteEmployee 
ON Employee
FOR DELETE
AS
BEGIN
  SELECT * FROM DELETED
END

--Let�s Delete one record from the Employee table

DELETE FROM Employee WHERE Id = 6;
select * from Employee;

--When we execute the above Delete statement, the data gets deleted from the Employee
--table whose Id is 6 along with it also displays the following deleted data as part of the deleted table.

--9) How to view the updating data in a table?

-- Create Update Trigger
CREATE TRIGGER trUpdateEmployee 
ON Employee
FOR UPDATE
AS
BEGIN
  SELECT * FROM DELETED
  SELECT * FROM INSERTED
END

--Let�s Update one record in the Employee table by executing the following update statement.
UPDATE Employee SET Name = 'Rocky', Salary = 9000 WHERE Id = 5

--Updating multiple records
UPDATE Employee SET Salary = 20000 WHERE Gender = 'Female'
-----------------------------------------------------------------
/*What are DDL TRIGGERS in SQL Server?
The DDL triggers in SQL Server are fired in response to a variety of data definition language (DDL) 
events such as Create, Alter, Drop, Grant, Deny, and Revoke (Table, Function, Index, Stored Procedure, etc�).
 That means DDL triggers in SQL Server are working on a database.

DDL triggers are introduced from SQL Server 2005 version which will be used to restrict 
the DDL operations such as CREATE, ALTER and DROP commands.*/

/*Types of DDL triggers in SQL Server?
There are two types of DDLs triggers available in SQL Server. They are as follows:

Database Scoped DDL Trigger
Server Scoped DDL Trigger*/

--1) Database Scoped DDL Triggers in SQL Server

/*Expand the Programmability folder. 
Then Expand the Database Triggers folder for a Database Scoped DDL Triggers*/

--Example 1
CREATE  TRIGGER  trRestrictCreateTable 
ON DATABASE
FOR CREATE_TABLE
AS
BEGIN
  PRINT 'YOU CANNOT CREATE A TABLE IN THIS DATABASE'
  ROLLBACK TRANSACTION
END
use sqltriggers1
create table sample2(id int);
select * from sample;
drop table sample

--Example 2
--Create a trigger that will restrict ALTER operations on a specific database table.

CREATE TRIGGER  trRestrictAlterTable  
ON DATABASE
FOR  ALTER_TABLE
AS
BEGIN
  PRINT 'YOU CANNOT ALTER TABLES'
  ROLLBACK TRANSACTION
END

select * from sample
alter table sample add score int
alter table sample drop column age

--Example 3
--Create a trigger that will restrict dropping the tables from a specific database.
CREATE TRIGGER  trRestrictDropTable
ON DATABASE
FOR DROP_TABLE
AS
BEGIN
  PRINT 'YOU CANNOT DROP TABLES'
  ROLLBACK TRANSACTION
END

drop table sample1

--Example 4
--Prevent users from creating, altering, or dropping tables from a specific database using a single trigger.
DROP TRIGGER trRestrictCreateTable ON DATABASE
DROP TRIGGER trRestrictAlterTable ON DATABASE
DROP TRIGGER trRestrictDropTable ON DATABASE

CREATE TRIGGER trRestrictDDLEventsdml
ON DATABASE
FOR CREATE_TABLE, ALTER_TABLE, DROP_TABLE
AS
BEGIN 
   PRINT 'You cannot create, alter or drop a table'
   ROLLBACK TRANSACTION
END

--Example 5
--Disable/Enable a Database Scoped DDL trigger in SQL Server

DISABLE TRIGGER trRestrictDDLEventsdml ON DATABASE

ENABLE TRIGGER trRestrictDDLEventsdml ON DATABASE

--Example 6
CREATE TRIGGER trRenameTable
ON DATABASE
FOR RENAME
AS
BEGIN
    PRINT 'You just renamed something'
END

sp_rename 'Emp', 'Employee'

select * from Employee

--2) Server-scoped DDL Triggers in SQL Server

CREATE TRIGGER trServerScopedDDLTrigger
ON ALL SERVER
FOR CREATE_TABLE, ALTER_TABLE, DROP_TABLE
AS
BEGIN 
   PRINT 'You cannot create, alter or drop a table in any database of this server'
   ROLLBACK TRANSACTION
END

/*
Where can I find the Server-scoped DDL triggers?
To find the Server-Scoped DDL Triggers in SQL Server Follow the below steps

In the Object Explorer window, expand the �Server Objects� folder
Then Expand the Triggers folder*/

--Disable/Enable Server-Scoped DDL trigger in SQL Server

 ENABLE TRIGGER trServerScopedDDLTrigger ON ALL SERVER 

 DISABLE TRIGGER trServerScopedDDLTrigger ON ALL SERVER

 DROP TRIGGER trServerScopedDDLTrigger ON ALL SERVER

 ------------------------------------------------
/*
INSTEAD OF Trigger:

INSTEAD OF trigger causes the INSERT, UPDATE, or, DELETE operation to be cancelled.
Due to this the SQL command submitted to SQL Server is discarded by the INSTEAD OF trigger.
In-fact the code within the INSTEAD OF trigger is executed instead of the submitted SQL command.
The INSTEAD OF trigger might be programmed to repeat the requested operation so that it looks like it could do something else altogether.
When INSTEAD OF triggers fire, SQL Server hasn�t yet made any changes and, consequently, hasn�t logged any changes.
INSTEAD OF trigger also don�t report any error warning because it works although the operation doesn�t go through.
This will be more clearer to you, if you this example:*/
CREATE TRIGGER InsteadOfStud
ON Employee
INSTEAD OF INSERT
AS
SELECT * FROM Employee where gender='female'

INSERT INTO Employee VALUES (6, 'Sam', 7600, 'Male', 1)

DROP TRIGGER InsteadOfStud

/*
AFTER Trigger:

AFTER triggers are often used for complex data validation.
These triggers can rollback, or undo, the insert, update, or delete if the code inside the trigger doesn�t like the operation.
The code can also do something else or even fail the transaction.
But if the trigger doesn�t explicitly ROLLBACK the transaction, the data modification operation will go as it was originally intended.
AFTER triggers report an error code if an operation is rolled back.
AFTER trigger takes place after the modification but before the implicit commit, so the transaction is still open when the AFTER trigger is fired, that is what the main advantage of using AFTER trigger.
So if we want to redo all the transactions then we can use the ROLLBACK keyword for all the pending transactions.*/

CREATE TRIGGER AfterStud
ON Employee
AFTER INSERT
AS
PRINT 'After Trigger'
RAISERROR('Error',16,1);
ROLLBACK TRAN;

INSERT INTO Employee VALUES (7, 'Jack', 7600, 'Male', 1)
SELECT count(*) FROM Employee
SELECT GetDate()

select * from Employee

DROP TRIGGER AfterStud

--------------------------------------
--CREATED_DATE AND MODIFIED_DATE USING TRIGGERS

 CREATE TABLE dbo.recipe (
 ID INT IDENTITY(1,1) PRIMARY KEY,
 [name] VARCHAR(50) NOT NULL,
 category VARCHAR(50) NOT NULL,
 steps VARCHAR(500) NOT NULL,
 ing01 VARCHAR(75),
 ing02 VARCHAR(75),
 ing03 VARCHAR(75),
 created_date DATETIME NOT NULL DEFAULT GETDATE(),
 modifed_date DATETIME
 )

insert into dbo.recipe(name,category,steps,ing01,ing02,ing03)values('Noodles','AllTimeFav','3','Water','Vegetables','Noodles')

select * from dbo.recipe

update dbo.recipe set ing02='Vegetables' where id=1

 CREATE TRIGGER dbo.set_modified_date on dbo.recipe FOR UPDATE AS
 BEGIN
     UPDATE dbo.recipe
     SET modifed_Date = GETDATE()
     FROM dbo.recipe INNER JOIN deleted d ON dbo.recipe.id = d.id
 END
 
 ALTER TABLE dbo.recipe ENABLE TRIGGER [set_modified_date]
 
 
-- Soft Delete using Triggers - instead of permanently deleting the records
 ALTER TABLE dbo.recipe
  ADD IsDeleted BIT NOT NULL DEFAULT 0;

CREATE OR ALTER TRIGGER SoftDelete_Recipe ON dbo.recipe
  INSTEAD OF DELETE AS
BEGIN
SET NOCOUNT ON;
UPDATE dbo.recipe
  SET IsDeleted = 1
  WHERE Id IN (SELECT Id FROM deleted);
END

select * from dbo.recipe

insert into dbo.recipe(name,category,steps,ing01,ing02,ing03)values('Coffee','Beverage','3','MIlk','Sugar','Coffee Powder')

delete from dbo.recipe where id=1











