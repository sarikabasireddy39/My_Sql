-- create datasets database 
create database datasets;
-- select database
use datasets;
-- 1. check tips schema
desc tips;
-- 2.change sex column name to gender
   alter table tips rename column sex to gender;
-- 3.chage gender,smoker columns as datatype as Enum,
  alter table tips modify column gender enum('Male','Female'), modify column smoker enum('Yes', 'No');
-- day columns datatypes as varchar
alter table tips modify column day varchar(20);
-- 4.convert total_bill and tip field datatype as float
alter table tips modify column total_bill float, modify column tip float;
-- 5.select all feilds data
select * from tips;
-- 6.select tota_bill and tips
 select total_bill,tip from tips;
-- 7.select female records
select * from tips where gender = 'female';
-- 8.select male records
select * from tips where gender = 'male';
-- 9.select non smoker female records
select * from tips where gender = 'female' and smoker ='No';
-- 10. selct male smoker records
select * from tips where gender = 'male' and smoker ='Yes';
-- 11.get records whose size is either 2 or 4
select * from tips where size =2 or size = 4;
			-- or --
select * from tips where size in(2,4);
-- 12.get the records whose in either 2,3,4,or 5
select * from tips where size =2 ||size =  3 ||size =  4 ||size =  5;
				-- or/in--
select * from tips where size in(2,3,4,5);
				-- or/between--
select * from tips where size between 2 and 5;
-- 13.get the records which is type is nosmoker total_bill
select total_bill from tips where smoker = 'No';
-- 13.get the records which is tip is morethan total_bill --
select * from tips where total_bill < tip;
-- 14.find the sunday records
select * from tips where day ='Sun';
-- 15. Find the total tip
select sum(tip) as "Total tip" from tips;
-- *-- Aggregates Functions on Group level --
-- 16.Find the total records count --
select count(*) as Total_records from tips;
-- 17. find the female records count
select count(*) as "Female records colunt" from tips where gender = 'Female';
-- 18.find the non-smoker records count and their total tip
select count(*) as "Non_Smoker Records" ,sum(tip) as "Total_tip" from tips where smoker ='No';
-- 19.find smoker the size 2(desecending order as per the tip)
select * from tips where size = 2 order by tip desc;
-- select column name from table_name WHERE condition ORDER BY column_name(based on which column we are ordering) desc or asc; --
-- 20.get the top 3 total bill records
select * from tips order by  total_bill desc Limit 3;
-- 21.get the top 2 male total bills
select  * from tips where gender='Male' order by total_bill desc Limit 2;
-- 22. get size 2 count
select count(*) from tips where size =2;
-- 23.get size 3 count
select count(*) from tips where size =3;
-- 24.get size 4 count
select count(*) from tips where size =4;
-- 25.get size count of each 2,3,4.
select size, count(*) from tips where size in(2,3,4) group by size ;
-- """if we want to add additional column USe along with aggregate function ,other wise it miss match with the data which is already resulted--
desc tips;
-- 26.get records count as per the gender --
select gender,count(*) from tips group by gender;
-- 27.get the female sizes count
select size,count(*) as Female_Record from tips where gender = 'Female' group by size;
-- 28.get each day total bill for smokers 
--	(sort the records in desc order as per the total_bill) --
select day,sum(total_bill) from tips where smoker ='Yes' group by day order by  Sum(total_bill) desc;
-- 29. get the each size male and female count
select size,gender,count(*)as record from tips group by size,gender;
-- 30.get the smokers count as per the gender[as per genders count the smoker[Yes]]
select gender,count(*) as "count_of_smokers" from tips where smoker = 'Yes' group by gender;
-- get the gender count as per the smoke[count _according to the smoke[Yes/No]]
select gender,smoker, count(*) as "total_count" from tips  group by gender,smoker;
