use itcompany;
select * from employees;
select * from department;
-- return records using *Equie Join*.
select E_id,E_name,D_Name from employees ,department where employees.D_id = department.D_id;
-- *natural join*
-- return employees details  with dept who belongs to some dept (Same Col_Name)
 select E_id,E_Name,D_Name,Salary from employees Natural Join department;
 -- if name of employees.D_id = department.D_id is not same it will combine all the 2nd table records from each record of 1st table.
 alter table department rename column D_id to Dept_id;
select E_id,E_Name,D_Name,Salary from employees Natural Join department;
alter table department rename column Dept_id to D_id;
-- return every employee details with department name using left table
select E_id,E_Name,D_Name,Location from employees 
left join 
department on employees.D_id=department.D_id;
-- select AP location employees details using inner Join
select E_id,E_Name,department.D_id,D_Name,Location 
from employees 
inner join 
department 
on employees.D_id=department.D_id 
where location='AP';
-- return the employee details my using right join
select E_id,E_Name,Salary from department right join employees on employees.D_id = department.D_id;
-- return each deprt employee details(use right join and keep department table right side,if we want all record from department table)
select D_Name,E_id,department.D_id,E_Name from employees right join department on employees.D_id = department.D_id;
-- 						[or]	it gives same results based on how condition/join has written
select D_Name,E_id,department.D_id,E_name from department left join employees on department.D_id = Employees.D_id;
-- full join(LJ union RJ)
(select E_id,E_Name,department.D_id,D_Name from employees right join department on employees.D_id = department.D_id) 
union
(select E_id,E_Name,department.D_id,D_Name from employees left join department on employees.D_id = department.D_id);
--  full join(LJ union_All RJ)
(select E_id,E_Name,department.D_id,D_Name from employees right join department on employees.D_id = department.D_id) 
union all
(select E_id,E_Name,department.D_id,D_Name from employees left join department on employees.D_id = department.D_id);
