**Numerical\&String Func**

**---------------------**



Numerical Functions:

\--------------------

\->decimal rounding values:

&#x09;	\* floor(val)->returns lower bound value

&#x09;			(floor\[7.6]=>7)

&#x09;	\* ceil(val)-> returns upper bound value

&#x09;			(ceil\[7.6]=>8)

&#x09;	\* round(val,D)->D specifies decimal Positions,eg:round(150,-2)->=100,or round(150,-3)= 1000 ,convert nearest 100's
if not specified any decimal places it will takes nearest value i.e lower \[or] Upper bound.

&#x09;			(round\[10.2674,2]=>10.26)

&#x09;			(round\[10.2674,0)=>10)or(round\[10.6674,0)=>11)

&#x09;

&#x09;	\* Truncate(val,D)-> It retuns the value that near to lower bound when decimal value is not specified.

&#x09;			    (Truncate\[10.2674,2]=>10.26)

&#x09;			    (Truncate\[10.2674,0]=>10) or (Truncate\[10.6674,0)=>10)

&#x09;



\->Sign Checker Function:

&#x09;		     #1(if val== +ve) eg:0.1=1

&#x09;       \*sign(val)--  #0(if val == 0)

&#x09;		     #-1(if val == -ve)





\->To find absolute value

&#x09;      \* ABS(val)=>it returns absolute value where -ve sign of number into +ve sign.

&#x09;			#ABS(-10)=10

&#x09;			#ABS(6)=6



\-> to return reminder and coffiecient

\-Mod(x,y)->it returns reminder value

\-Div(x,y)->returns co-efficient without fraction

\*Mod(10,2)=0

\*Div(3,2)=1



\->To find power and square-root values

\->Pow(x,y)=x^y

&#x09;\*pow(2,3)=>2^3=>8.

\->SQRT(x)->SQRT(9)=3.0

&#x09;\*SQRT(10)3.17...



\->To Find greatest and least values in List

GREATEST(v1,v2,v3....):it returns greatest value in specified list.If all are NoN-Null values.if any value in null it return null.



&#x09;		**\*NOTE: there no comparisions possible with null values.**



LEAST(v1,v2,v3,...):It returns least values in specified List. if all values are Non-Null values,if any value in null it return null.



\->To find first Non-Null values\[or] Null Handling Functions(IS\_NULL()):						Discount Table

&#x09;\*COLAESCE(v1,v2,v3): It returns the null values with first non-null value in the table or list. ----------|------------|---------										eg:(COLAESCE(10,20,30,null)-10 replace the null value here)                 values             After **Colaesce**

&#x09;			eg\*\*(COLAESCE(Discount,0)= Null value replace with 0 here.\*\*

&#x09;												     10			10

&#x09;			COLAESCE(10,0)=10							     20			20

&#x09;			COLAESCE(20,0)=20							     0			0

&#x09;												     Null		0



\--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

\--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

String Functions:

&#x09;->Case Convertion Func:

&#x09;	\* UPPER(str) or UCASE(str):It converts string into upper case

&#x09;	\* LOWER(str) or LCASE(STR):It converts string into lowercase

&#x09;->String Concatination:

&#x09;	\*CONCATE(s1,s2,s3...):It returns a single string combineing with all Substrings

&#x09;				eg:CONCATE('A','B','C')->'ABC'

&#x09;	\*CONCATE\_WS(SEP,S1,S2,S3,...):It returns the single string as all substrings joins are with the Seperator.

&#x09;					if we want to specify the separator differently,

&#x09;->String length Finding:

&#x09;	\*CHARLENGTH(Str):It returns total number of charecters in a string in length.-ie it includes special charecters as well but not takes extra bytes to store.

&#x09;	\*LENGTH(str):It returns string length in-terms of bytes. i.e it treats special charecters as dif size of bytes sometimes.

&#x09;->White Space Removing:

&#x09;	\*TRIM(STR):It removes leading and lagging white spaces,.

&#x09;	\*LTRIM(str):It removes leading white space of a string.

&#x09;	\*RTRIM(STR):It removes

&#x09;->String Padding:

&#x09;	\*LPAD(str, len, pad\_str): 00076,Adds the 0's before the str which is lesser than the specified length.

&#x09;	       76,   5    ,0

&#x09;	\*RPAD(str, len,pad\_str): 10.620,adds 0's after the str according to the specified length.

&#x09;	      10.62, 6    ,0



&#x09;->Substring Extraction: **IN SQL INDEXING START'S FROM 1.LENGTH START'S FROM 1, BUT ROW NUMBER START'S FROM 0.**

&#x09;	\*LEFT(str,len):It extracts substring from string with specified length from left side of string.

&#x09;			LEFT(sarikareddy,6)=sarika

&#x09;	\*RIGHT(str,len):It extracts substring from string with specified length from right side of string.

&#x09;			RIGHT(sarikareddy,5)=reddy

&#x09;		EG:Concate(LEFT(First\_name,1),' ',last\_name)--B Sarika

&#x09;	\*Substring(str,start\_pos,length):extracts substring from mid of string with specified length from specified position.

&#x09;			Substring(sarikabasireddy,7,4)=basi

&#x09;->Substring Index finding:

&#x09;	\*INSTR(sub\_str,string):It returns first occurrence of substring index.

&#x09;			EG:INSTR(a,sarika)=2

&#x09;	\*LOCATE(sub\_str,string,pos):It returns first occurrence of substring index,but it starts checking from specified Position



&#x09;			EG:LOCATE(a,sarika,3)=checks in rika and return 'a' from rika.

