**views**

\-----

\-->multiple table with number coulumns

but I want some columns from them

so we use joins to get the records combining multiple tables.

**-->view is an virtual table, we can create using select query.**

**-->view always stores query results,it doesn't store physical data.**



**Syntax: CREATE VIEW VIEW\_NAME AS**

**-------	SELECT COL1,COL2... FROM TABLE\_NAME**

&#x09;**WHERE condition;**



**1).Advantages:**

**--------------**

**-->it can provide security for the data**

**-->it can control data access / improve data control\[giving access on tables based on conditions:like insert ,update]**

**-->it can store business logic's in views.**

**-->it reduces company experts cost**

\-->don't give access to the original tablels

\--> eg: student info, that views hiding sensitive information.





**2).disadvan: it always consume more memory space**

&#x20;  --------

\----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**TYPES OF VIEWS:**

**---------------**

=>simple view : This view creates on single table. Without group by,Distinct, join.

&#x09;	\[we can manipulate the data in simple view using insert,delete,update.]



=>complex view : we can't manipulate the data in complex views because it combines the data using joins,group by,conditions etc,.

