Stored Procedures:

\------------------

A stored Procedure is a precompiled SQL opretaions.those are stored in database with procedure name. It is resuable

|----------|Procedure name

|----------|it complies only once because it stores set of queries.

|----------|we can also modify queries inside the procedure using alter that time we can compile again so it execute all those modified queries at a time

|----------|without complileing every time.



**client|------single request----->database**

&#x20;  **^**

&#x20;  **|				    |**

&#x20;  **|----------SINGLE RESPONSE<------|**



\[Precompiler:]



Advantages:

\-----------

\-> It is Precompiled SQL Query

\-> It stored multiple SQL  operations

\-> Used to Business Logics

\-> stored procedures are reusable

\-> It reduces Network Traffic



Disadvantages:

\--------------

\-> It consumes memory space

\-> To create procedure,It Needs Experts.



Syntax:

\-------

\-- TO IDENTIFY WHOLE QUERIES IN SINGLE PART, WE SPECIFYING BY DELIMITER BY CHANGING SYMBOLS AS WE NEED

\-- HERE WE USING // AS DELIMETER TO END THE 1PROCEDURE TO EXECUTE QUERIES.

\-- If we can't specify any delimeter it consider ; as end of the procedure.for that we must specify a delimeter.

DELIMETER//

CREATE PROCEDURE PROCEDURE\_NAME \[(parameters\_list)->optional]

BEGIN;

&#x09;--SQL Operations;

END//

DELIMETER;

Parameters:

\----------- The parameters are acts like a inputs and outputs to the procedure

&#x09;   Syntax:

&#x09;   --------

&#x09;		\[IN/OUT/INOUT] Parameter\_name datatype

&#x09;

\--> IN:

\--> OUT:

\--> INOUT:



===>Procedure calling:

&#x09;	Syntax:

&#x09;	------- Call Procedure\_name(arguments);

Else-IF:

\----------delimiter //

create procedure procedure name(in x\_val int)

begin

\---------- if condition then

&#x09;	 select results;

&#x09;   else if condition then

&#x09;	select results;

&#x09;   else 

&#x09;	select results;

&#x09;   end if;

end //

delimiter ;



