create database assesment
use assesment

create table salesman
(
salesmain_id int,
sname varchar(30),
city varchar(30),
commission float 
)

insert into salesman values (5001,'james hoog','new york',0.15),(5002,'nail knite','paris',0.13),(5005,'pit  alex','london',0.11),(5006,'Mc lyon','paris',0.14),(5007,'paul adam','rome',0.13),(5003,'lauson hen','san jose',0.12);

select * from salesman

create table customer
(
 customer_id int ,
 cust_name varchar(30),
 city varchar(30),
 grade int , 
 salesman_id int
 );

 insert into customer values (3002,'nick rimando','new york',100,5001),(3007,'brad davis','new york',200,5001),(3005,'graham zusi','california',200,5002),(3008,'julian green','london',300,5002),(3004,'fabian johnson','paris',300,5006),(3009,'geoff cameron','berlin',100,5003),(3003,'jozy altidor','moscow',200,5007) 

 select * from customer

 insert into customer (customer_id,cust_name,city,salesman_id) values (3001,'brad guzan','london',5005);

 create table orders
 (
 ord_no  int,
 purch_amt float,
 ord_date date,
 customer_id int,
 salesman_id int
 )

 insert into orders values (70001,150.5,'2012-10-05',3005,5002),(70009,270.65,'2012-09-10',3001,5005),(70002,65.26,'2012-10-05',3002,5001),(70004,110.5,'2012-08-17',3009,5003),(70007,948.5,'2012-09-10',3005,5002),(70005,2400.6,'2012-07-27',3007,5001),(70008, 5760, '2012-09-10', 3002, 5001),(70010, 1983.43, '2012-10-10', 3004, 5006),(70003, 2480.4, '2012-10-10', 3009, 5003),(70012, 250.45, '2012-06-27', 3008, 5002),(70011, 75.29, '2012-08-17', 3003, 5007),(70013, 3045.6, '2012-04-25', 3002, 5001);

 select s.sname,c.cust_name,c.city from salesman as s join customer as c on s.city=c.city;

 select c.cust_name,c.city,s.sname,s.commission from salesman as s join customer as c on s.commission>0.12;

 select o.ord_no,o.ord_date,o.purch_amt,c.cust_name,c.grade,s.sname,s.commission from orders as o join customer as c on c.customer_id=c.customer_id join salesman as s on s.salesmain_id=s.salesmain_id; 

 select o.ord_no,o.purch_amt,c.cust_name,c.city from orders as o join customer as c on purch_amt>500 and purch_amt<2000

 select c.cust_name,c.city,c.grade,s.sname,s.city from customer as c join salesman as s on c.salesman_id = s.salesmain_id order by c.customer_id asc
