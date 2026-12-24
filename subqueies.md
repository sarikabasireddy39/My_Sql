subqueies:

\---------

single row sub query

multi-row subquery

nested sub queries



4).co-related subquery:

\-------------------

\->always subquery depends on the outer query.

\->select \* from employees;



emp1:

E1	A	d1	30.00-------|

E2	B	d1	35.00	    |

E3	C	d2	25.00	    |

E4	D	d2	29.00	    |

E5	E	null	31.00	    |

&#x09;			    |comparing emp1 record with all emp2 records... 

emp2:				    |emp1 record3 with all records in emp2

E1	A	d1	30.00-------|{return's max(salary) from matching department id}

E2	B	d1	35.00-------|

E3	C	d2	25.00-------|

E4	D	d2	29.00-------|

E5	E	null	31.00-------|



compare: select \* from employees emp1 

&#x09;	where emp1.salary =

&#x09;	"select max(salary) from employees emp2 

&#x09;	where emp2.d\_id = emp1.d\_id" | E2	B	d1	35.00 |

&#x09;	      ---------------------  | E4	D	d2	29.00 |

&#x09;	      in corelated subquery,evrey time the subquery will be excute

&#x09;	EG: emp1.d1=emp2.d1 if it matches ,returns salary \[max(salary if both dept are same,checks maximum in it)]

Note: We cn't compare null values so here the results are d1,d2 max(salaries)based on depart\_id's.



**-- return the minimum salary employee details in each dept**

select \* from employees emp1 where emp1.salary = (select min(salary) from employees emp2 where emp2.d\_id =emp1.d\_id);



**-- return the employee details those salary is morethan their dept avg salary**

select \* from employees emp1 where emp1.salary > (select avg(salary) from employees emp2 where emp2.d\_id =emp1.d\_id);

