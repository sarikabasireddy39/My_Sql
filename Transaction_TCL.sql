create database bank;
create table accounts(ACC int,Name varchar(20), Amount int);
insert into accounts(ACC,Name,Amount) values ( 101,'Raju',5000),
(102,'Mahi',2000),
(103,'Vignesh',10000);
select * from accounts;
-- transfer 3000 from vignesh account to raju account
-- start transaction 
start transaction; -- once the set of operations has been done or rollback, again we need to start with start transaction;
-- debit operation
set sql_safe_updates = 0;
update accounts SET Amount = amount - 3000 where acc = 103;

-- credit operation
update accounts SET Amount = amount + 3000 where acc = 101;
select * from accounts;
rollback; -- before commit rollback effects the updated table data. 
commit; -- permenently saved once commit has done
rollback; -- so this rollback after commit; does'nt effect updated table.
-- start transaction; it start's new transaction.
-- if we can't start with start transaction; it will effect on original table  
-- so that time time we can't rollabck because it saves transaction permenantly. 
start transaction;
-- credit
update accounts SET Amount = amount - 1000 where acc = 101;
-- debit
update accounts SET Amount = amount + 1000 where acc = 102;
select * from accounts;
-- save point
savepoint sp1;


-- credit
update accounts SET Amount = amount - 1000 where acc = 101;
-- debit
update accounts SET Amount = amount + 1000 where acc = 103;
savepoint sp2;
--   after the opretaions either we will do commit or rollback. 

rollback to sp1;-- it rollbacks after sp1.alter
rollback; -- it rollbacks to initial stage of sp1 i.e rollabcks to before savepoint.
select * from accounts;
-- commit;