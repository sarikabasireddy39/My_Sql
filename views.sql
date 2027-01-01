use itcompany;
-- Simple View
-- create view with it(d1) employees
create view it_employees as select * from employees
where d_id = 'd1';
-- select itemployees details
select * from it_employees;
-- insert data
insert into employees values ('e6','F', 'd1', '25');
select * from it_employees;

-- by using view update e1 salary as 45
set sql_safe_updates = 0;
update it_employees set  salary = 45 where e_id='E1';
select * from it_employees;

-- create view with each dept,employee count, and max salary, min salary.
# drop view it_emp2;
# create view it_emp2 as select d_id, count(*),max(salary),min(salary) from it_employees group by d_id;
# select * from it_emp2;
drop view it_emp2;
create view it_emp2 as select d_id, count(*),max(salary),min(salary) from employees group by d_id;
select * from it_emp2;