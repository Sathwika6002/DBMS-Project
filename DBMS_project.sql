create database manage;
use manage;
create table dept(deptid int primary key auto_increment,deptname varchar(10) not null,hod varchar(20));
select * from dept;
insert into dept(deptid,deptname,hod)values(101,'CSE','Dr.Ravi'),(102,'EEE','Dr.Priya'),(103,'ECE','Dr.Kumar'),(104,'Civil','Dr.Suresh'),(105,'CSIT','Dr.Meena');

create table stud(sid int primary key auto_increment,sname varchar(20) not null,gender enum('Male','Female','Other'),age int check(age>=16 and 25),email varchar(40) unique key,deptid int,foreign key(deptid) references dept(deptid));
select * from stud;
insert into stud(sid,sname,gender,age,email,deptid)values(1,'Anjali','Female',20,'anjali23@gmail.com',102),(2,'Kiran','Male',21,'Kiran@gmail.com',103),(3,'Sneha','Female',18,'Sneha@gmail.com',101),(4,'Arjun','Male',23,'Arjun@gmail.com',105),(5,'Divya','Female',21,'Divya@gmail.com',104);

create table fac(fid int primary key,fname varchar(20),desi varchar(20),deptid int,foreign key(deptid) references dept(deptid));
select * from fac;
insert into fac(fid,fname,desi,deptid)values(1,'Anitha Devi','Professor',102),(2,'Rajesh kumar','Assistant Professor',101),(3,'Priya Sharma','Professor',103),(4,'Meena Reddy','Ass.Professor',101),(5,'Amardeep','Professor',105);


create table cou(cid int primary key,cname varchar(10) unique,cre int check(cre>0),fid int,foreign key(fid) references fac(fid));
select * from cou;
insert into cou(cid,cname,cre,fid)values(201,'DBMS',4,1),(202,'Python',2,3),(203,'ML',3,1),(204,'DS',4,2),(205,'BCT',3,4);


create table enrol(eid int primary key,sid int,cid int unique,sem int,gra varchar(2),edate datetime default current_timestamp ,foreign key(sid) references stud(sid) on delete cascade,foreign key(cid) references cou(cid) on delete cascade);
select * from enrol;
insert into enrol(eid,sid,cid,sem,gra)values(301,1,201,3,'B'),(302,2,203,4,'A'),(303,1,202,3,'C'),(304,3,204,4,'D'),(305,2,205,3,'C');

