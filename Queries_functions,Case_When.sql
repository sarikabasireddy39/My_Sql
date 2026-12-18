use datasets;
desc tips;
select * from tips;
-- 1.find the totalbill for size 2 and rounded to 2 decimal places
select round(sum(total_bill),2) as "Totalbill" from tips where size=2;
-- 2.find the totalbill,minimum,maximum and average bills of each size
-- 					and return it as nearest integer
select size,round(sum(total_bill),0) as "Total_bill",
					round(min(total_bill),0) as "Min_bill", 
                    round(max(total_bill),0) as "Max_bill", 
                    round(avg(total_bill),0) as "Avg_bill"
                    from tips 
                    group by size;

-- 3.return the sizes total record count which is more then 30
select size, count(*) from tips group by size having count(*) > 30;
-- 3.1 return the records count in desc order,which is day wise total count is 
-- 										more than 25
select day,count(*) as "total_count" from tips group by day having count(*) > 25 order by total_count desc;
-- 4.find the which day more people came for food
select day,sum(size) as "Total_people"
 from tips group by day 
 order by total_people desc 
 Limit 1;
-- 5.find the maximum tip given on as per the day
select day,max(tip) from tips group by day;
-- 7.return each size smoker count in desc order as per the count
select size,count(*) as "total_count" from tips
where smoker = "Yes" group by size order by total_count desc;


-- if() function syntax:
-- if(condition, true_exp,false_exp)
-- return the records as if smoker as 1 and non smoker as 0
select smoker ,if(smoker='yes', 1, 0),gender, if(gender='male',1,0) from tips;

-- return unique values in day field
select distinct(day) from tips;
select day from tips group by day;
-- return unique value in time
select distinct(time) from tips;
-- case when syntax
/* CASE WHEN condition THEN exp
			WHEN condition THEN exp
            ELSE exp
	END */
    select distinct day, case when day ='Thur' then 4
					 when day = 'fri' then 5
                     when day = 'sat' then 6
                     when day = 'sun' then 7
                     End as day_number from tips;
	
-- return total bill as below 15-low ,15-30 - medium above 30 high
 select total_bill ,case when total_bill < '15' then 'low'
						when total_bill >= '15' then 'medium' #15 < total_bill < 30 then 'medium'
                        when total_bill > '30' then 'High'		#else 'High'.
                        end as category from tips;
select total_bill, if(total_bill < '15','low', if(15<total_bill <= '30','medium', 'High')) as category from tips;
select gender, count(*) from tips group by gender;
 SELECT
    SUM(CASE WHEN gender = 'Female' THEN 1 ELSE 0 END) AS Female,
    SUM(CASE WHEN gender = 'Male' THEN 1 ELSE 0 END) AS Male
FROM tips;