Joins

:The joins are used to extract data from multiple tables to create a another table as results.

Types of joins:-

\---------------



&#x09;1)Inner join:

&#x09;	   \* Inner join 	|

&#x09;	   \* Equie Join		|

&#x09;	   \* Non-Equie Join 	|**\[These results are Type of Inner Join]**

&#x09;	   \* Nature Join	|

&#x09;	   \* Self join		|



&#x09;2)Outer join:

&#x09;	  -- Left join

&#x09;  	  -- right join

&#x09; 	  -- full join



&#x09;3)Cross Join:











=>Inner JOin: The inner join is used to return the matching data from both the tables where it is matches the condition.





&#x09;	Syntax: SELECT col\_n1,col\_n2,...FROM LEFT\_TABLE\_NAME

&#x09;	-------  jOIN NAME

&#x09;		 RIGHT\_TABLE\_NAME

&#x09;		 ON JOIN\_Condition;

=>Equie join: The equie join means ,Join the multiple tables by establishing the condition with equals to(=) operator.

&#x09;	

&#x09;	Syntax:

&#x09;	-------

&#x09;		SELECT col\_n1,clo\_n2,... from Table1,Table2 where Join\_condition;

&#x09;		eg: select E\_id,D\_Name from Employees,Department where D\_id=d1;



=>Non-Equie Join: Join multiple tables by establishing condition with relational operator except '=' operator.

&#x09;	Syntax:

&#x09;	------- select E\_id,D\_Name from Employees,Department where salary > 30;



=>Natural Join: The natural join,joins the multiple tables based on one common field name. IF THERE IS NO COMMON FIELD IT RETURN CROSS JOIN RESULTS.

&#x09;	Syntax:									SO,That it return all the record from second table with each record of first table

&#x09;	-------

&#x09;	SELECT col1,col2,...

&#x09;	FROM T1 Natural join T2;



=>LEFT JOIN \[OR] LEFT OUTER JOIN: It retrives all the records from left table and matching records from right table.

&#x09;			   Otherwise ,if it doen't match returns null.

&#x09;		Syntax:

&#x09;		-------SELECT col\_n1,col\_n2,...FROM LEFT\_TABLE\_NAME

&#x09;			  Left\_Join

&#x09;			 RIGHT\_TABLE\_NAME

&#x09;		 	 ON JOIN\_Condition;



&#x09;		 ---select E\_id,E\_Name,D\_Name,Salary from employees left join department on employees.D\_id=department.D\_id;



=>RIGHT JOIN \[OR] RIGHT OUTER JOIN: It retrives all the records from RIGHT table and matching records from LEFT table.

&#x09;			   Otherwise ,if it doen't match returns null.







=>FULL JOIN: In my sql full join is not support directly,but we can achieve using set operator with left join and right join. 

&#x09;	















































&#x09;		

