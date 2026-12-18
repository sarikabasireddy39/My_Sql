**DateTime Functions**

**------------------**

**->To get current time or dae:**

&#x09;\*\*\*\*\*NOW() orCurrent\_timestamp():It returns current time stamp

&#x09;\*CURDATE() or CURRENT\_DATE():It returns current Date

&#x09;\*CURTIME() or CURRENT\_TIME():It returns current time

**#** when the user is created for the application use default value as "created@",So it returns the time when the user was created.



\->Extract units from timestamp

&#x09;	timestamp=2026-11-26  11:02:33

&#x09;	Date(timestamp)=2026-11-26---------Year(timestamp)=2026,Month(Date)=11,Day(Date)=26,Monthname(Date),Quater(Date).

&#x09;	time(timestamp)=11:02:33 ----------Hour(time)=11,Minute(time)=02,second(time)=33

&#x09;	Extract(unit from date) or Extract(unit from time): it is common to return any unit.

**#** we can also return 2 units at time using side by side unit (Year-month).



\->Arthematic Operations on Date\&Time

&#x09;	Date=2026-12-03

&#x09;	DATE\_ADD(Date, interval val unit)=EG:(2026-12-03, INTERVAL 3 Month)=2027-03-03.

&#x09;	DATE\_SUB(Date, interval val unit)=EG:(2026-12-03, INTERVAL 3 Month)=2026-09-03.

&#x09;	DATE\_DIFF(DATE1,DATE2):It returns two dates difference interval days.

&#x09;				EG:DATE\_DIFF(2026-12-03,2025-12-01)=365+2=367.

&#x09;	TIME\_DIFF(TIME1,TIME2):It returns two times difference interval time.

&#x09;	TIMESTAMP\_DIFF(UNIT,DATE1,DATE2):It Extract year differences.

&#x09;				EG:(YEAR,2026-12-03,2025-12-05)=0

\->STR\_TO\_DATE FORMATS:converts into string to date

&#x09;	STR\_TO\_DATE(Str,format):STR\_TO\_DATE("04-11-2026",%Y-%M-%D)=2026-11-04.

&#x09;				year---	%Y=2026, %y=26,

&#x09;				Month--	%M=full month name %b=Nov %m=(01-12) %c=(1-12)\["month number without leading zero's]

\-					Day----	%a=abbrivate day name eg:(Mon), %d=2-digit number(01-30),

&#x09;				Hour--- %H=(0=23Hours),%h=(0-12 hours),%i=(00-59 minutes),%s=(00-59 seconds),%p=(AM/PM-indicates).

