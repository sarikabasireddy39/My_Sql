###### DQL: Data Query language,

###### &#x09;		 -we can retrieve/fetch the data from the tables,

###### &#x09;		 -it doesn't effect data in the table.



SELECT:

\------- This command is used to fetch data from the table
**syntax:** SELECT \*FROM TABLE\_NAME;

###### &#x09;     \[OR]

**\[O]**	**5**SELECT COL\_NAME1,COL\_NAME2,...

**\[r]**	**1**FROM TABLE\_NAME

**\[d]** **=**	**2**WHERE CONDITION

**\[e]**	**3**GROUP BY CLO\_NAME

**\[r]**	**4**HAVING AGGREGATE condition

&#x09;**6**ORDER BY COL\_NAME DESC/ASC

&#x09;**7**LIMIT NO\_OF\_RECORDS;



eg:write a query to show the whose salary is top 2 places?



###### CLAUSES:

&#x09;   \*FROM: The from clause ,it checks that the table exist in selected database or not.

&#x09;   -------

&#x09;   \*WHERE: The where clause is used to filter the records one by one as per condition.(row wise filtration)

&#x09;   -------

&#x09;   \*GROUPBY: The group by clause is used to find the aggregate values on group of records.(column wise data filtration)

###### &#x09;             **Aggregate functions**: THESE ARE BUILT IN FUNCTIONS ,THIS FUNCTIONS USED TO FIND AGGREGATE VALUES ON GROUP OF RECORDS.

&#x09;						**I.E,: SUM,AVERAGE,MIN,MAX,COUNT.**

&#x09;			**1> COUNT: This func counts non-null records only**

&#x09;		**--Q: COUNT THE EMPLOYEES AS PER EACH DEPT :** SELECT COUNT(EMP\_ID) FROM EMPLOYEES GROUP BY DEPT;

&#x09;			2> **MIN**(FIELD\_NAME): This function finds minimum value inside the dpecified feildname;

&#x09;			3> **max**(this func find max value in a specified feild)

&#x09;			4> **avg**(it finds avg value)

&#x09;			5> **sum**(it finds sum of values in specified feilds)

&#x09;

&#x09;   \*Having: it will filters the group as per aggregated conditions;

&#x09;   --------

&#x09;   \*Select: it retrives result based on filteration(use aggregate function when having group by clause.

&#x09;   --------

&#x09;   \*orderby: as per the feild result will sort by asc/desc'

&#x09;   --------

&#x09;   \*Limit: shows top records based on conditons;

&#x09;   --------

