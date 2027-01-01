-- stored procedures
create database bank;
use bank;
create table account(ACC int,Name varchar(20), Amount int);
insert into account(ACC,Name,Amount) values ( 101,'Raju',8000),
(102,'Mahi',2000),
(103,'Vignesh',4000);
select * from account;
delimiter //
create procedure get_account()
begin
	select * from account;
    end //
delimiter ;
call get_account();

-- create procedure, that should return the records which is morethan some 'x' amount
delimiter //
create procedure get_high_blac_account(in x_val int)
begin 
	select * from account where amount > x_val;
end //
delimiter ;
-- call procedure
call get_high_blac_account(5000);
call get_high_blac_account(2000);

-- create procedure with out parameter
-- return the total account count
delimiter //
create procedure ttl_acc(out count int) -- counts variable here
begin
	select distinct count(*) into count from account;
end //
delimiter ;  
-- variable defining 
-- set @variable name  = initializing
set @total =0;
call ttl_acc(@total);
select @total;-- select data from variable

-- inout parameter
-- create procedure to find the accounts count, those accounts amount is morethan some 'X' amount
delimiter //
create procedure acc_details(inout x_val int , count int)
begin 
	select distinct count(*) into count from account where amount > x_val;
end //
delimiter ;
-- call procedure
set @ttl = 0;
set @check_amt = 3000;
call acc_details(@check_amt, @ttl);
select @ttl;


-- using in and out parameters
delimiter //
create procedure acc_detail(in x_val int ,out count int)
begin 
	select distinct count(*) into count from account where amount > x_val;
end //
delimiter ;
--
set @ttl1=0; -- reset for next check
call acc_detail(3000,@ttl1); -- change condition according to our requirement
select @ttl1; -- check result
-- use it campany
use itcompany;
select * from employees;
-- delimiter //
-- create procedure dept_emp_cnt(in dept_name varchar(20), out count int)
-- begin
-- select count(*) into count from employees where dept ='it';
-- alter operations are complex in procedures
-- so use drop procedure to create again ..



use bank;
-- create a procedure to transfer amount
delimiter //
create procedure transfers(in sender int, in receiver int,in transfer_amt int)
begin
	-- declare variable inside procedure
	declare row1 int default  0;
    declare row2 int default  0;
	start transaction;
    -- debit operation
    update account set Amount = Amount - transfer_amt where ACC = sender and amount > transfer_amt;
    
    set row1 = row_count();
       
    -- credit operation
    update account set Amount = Amount + transfer_amt where ACC = receiver; -- and amount > transfer_amt;
    set row2 = row_count();
    if row1 = 1 and row2 = 1 then
		commit;
    else 
		rollback;
	end if;
    end //
    delimiter ;
set sql_safe_updates =0;
    call transfers(102,103,2000);
    select * from account;
    drop procedure transfers;
-- create procedure to check numbers are positive ,negative or zero
delimiter //
create procedure Check_Num(in X_val int)
begin
	 if X_val > 0 then
		select "Positive" as result;
	 elseif X_val < 0 then
		select "negative" as result;
	else 
		select "zero" as result;
	end if;
    end //
    delimiter ;
    call check_Num(3);
    call check_Num(0);
    call check_Num(-3);