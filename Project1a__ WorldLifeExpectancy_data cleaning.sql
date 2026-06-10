#world life expectancy data cleaning

use world_life_expectancy;

SELECT * FROM world_life_expectancy;

#there are a few missing values on some clumuns
-- eg some status bits are missing so they need populating


#we remove duplicates first
select Country, Year, concat(Country, Year)
FROM world_life_expectancy;

#we now do a count on the concatenation
select Country, Year, concat(Country, Year), count(concat(Country, Year))
FROM world_life_expectancy
group by Country, Year, concat(Country, Year)
having count(concat(Country, Year)) > 1;

#we have 3 ducpilcates and we identifiy them by the row id
#we would need to write a query that showcases the row id that we can then delete

select Row_ID,
concat(Country, Year),
row_number() over (partition by concat(Country, Year) order by  concat(Country, Year)) as Row_Num
from world_life_expectancy
;   
-- this above just shows the Row_ID

select * 
from (
	select Row_ID,
    concat(Country, Year),
    row_number() over (partition by concat(Country, Year) order by  concat(Country, Year)) as Row_Num
    from world_life_expectancy
    ) as Row_table
where Row_Num > 1
;    

#now we have the row_id so we delete the duplicate row id 
 delete from world_life_expectancy
 where 
	Row_ID in (
    select Row_ID 
from (
	select Row_ID,
    concat(Country, Year),
    row_number() over (partition by concat(Country, Year) order by  concat(Country, Year)) as Row_Num
    from world_life_expectancy
    ) as Row_table
where Row_Num > 1)
;

#when we try and run the previous quieries it should not show any data
SELECT * FROM world_life_expectancy;

#we now look for NULL VALUES
SELECT * 
FROM world_life_expectancy
where Status = '';

-- we need to find the two distinct statuses to see how to populate the empty ones
SELECT distinct(Status) 
FROM world_life_expectancy
where Status <> '';  
-- where it is not blank <>

#we would then joun the tables to itself
update world_life_expectancy t1
join world_life_expectancy t2
	on t1.Country = t2.Country
set t1.Status = 'Developing'
where t1.Status = ''
and t2.Status <> ''
and t2.Status = 'Developing'  
;  
    
SELECT * 
FROM world_life_expectancy
where Status = '';

SELECT * 
FROM world_life_expectancy
where Country = 'United States of America';

update world_life_expectancy t1
join world_life_expectancy t2
	on t1.Country = t2.Country
set t1.Status = 'Developed'
where t1.Status = ''
and t2.Status <> ''
and t2.Status = 'Developed'
;
    
SELECT * 
FROM world_life_expectancy
where Status = '';   
-- there is no more nulls anymore


#life expectancy column
SELECT * 
FROM world_life_expectancy
where `Life expectancy` = '';  

#we can do an average of the two values from previous and next year and we do that by doing a self join
select Country, Year, `Life expectancy`
from world_life_expectancy;
# where `Life expectancy` = '';

#we use a self join
select t1.Country, t1.Year, t1.`Life expectancy`,
t2.Country, t2.Year, t2.`Life expectancy`
from world_life_expectancy t1
join world_life_expectancy t2
	on t1.Country = t2.Country
    and t1.Year = t2.Year - 1;
    
    
select t1.Country, t1.Year, t1.`Life expectancy`,
t2.Country, t2.Year, t2.`Life expectancy`,
t3.Country, t3.Year, t3.`Life expectancy`
from world_life_expectancy t1
join world_life_expectancy t2
	on t1.Country = t2.Country
    and t1.Year = t2.Year - 1
join world_life_expectancy t3
	on t1.Country = t3.Country
    and t1.Year = t3.Year + 1 
;

#we take average from t2 ad t3 and populate blank
select t1.Country, t1.Year, t1.`Life expectancy`,
t2.Country, t2.Year, t2.`Life expectancy`,
t3.Country, t3.Year, t3.`Life expectancy`
from world_life_expectancy t1
join world_life_expectancy t2
	on t1.Country = t2.Country
    and t1.Year = t2.Year - 1
join world_life_expectancy t3
	on t1.Country = t3.Country
    and t1.Year = t3.Year + 1 
where t1.`Life expectancy` = ''
;


#now we calculate by FINDING AVERAGE
select t1.Country, t1.Year, t1.`Life expectancy`,
t2.Country, t2.Year, t2.`Life expectancy`,
t3.Country, t3.Year, t3.`Life expectancy`,
round((t2.`Life expectancy` + t3.`Life expectancy`)/2,1)
from world_life_expectancy t1
join world_life_expectancy t2
	on t1.Country = t2.Country
    and t1.Year = t2.Year - 1
join world_life_expectancy t3
	on t1.Country = t3.Country
    and t1.Year = t3.Year + 1 
where t1.`Life expectancy` = ''
;

#now we have to update
update world_life_expectancy t1
join world_life_expectancy t2
	on t1.Country = t2.Country
    and t1.Year = t2.Year - 1
join world_life_expectancy t3
	on t1.Country = t3.Country
    and t1.Year = t3.Year + 1 
set t1.`Life expectancy` = round((t2.`Life expectancy` + t3.`Life expectancy`)/2,1)
where t1.`Life expectancy` = ''
;

#now to confirm
select t1.Country, t1.Year, t1.`Life expectancy`,
t2.Country, t2.Year, t2.`Life expectancy`,
t3.Country, t3.Year, t3.`Life expectancy`,
round((t2.`Life expectancy` + t3.`Life expectancy`)/2,1)
from world_life_expectancy t1
join world_life_expectancy t2
	on t1.Country = t2.Country
    and t1.Year = t2.Year - 1
join world_life_expectancy t3
	on t1.Country = t3.Country
    and t1.Year = t3.Year + 1 
where t1.`Life expectancy` = ''
;  
-- NOW IT IS ALL BLANK, IT ALL WORKED


select Country, Year, `Life expectancy`
from world_life_expectancy
#where `Life expectancy` = ''
;   
-- EVERYTHING IS NOW POPULATED

select Country, Year, `Life expectancy`
from world_life_expectancy
where `Life expectancy` = '';  
-- IT IS ALL EMPTY

