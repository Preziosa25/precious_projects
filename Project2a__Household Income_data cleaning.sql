#HOUSEHOLD INCOME

use us_household_income_statistics;

use us_household_income;


select *
from us_project.us_household_income_statistics;

alter table us_project.us_household_income_statistics rename column `ï»¿id` to `id`;

select *
from us_project.us_household_income;

select *
from us_project.us_household_income_statistics;

select count(id)
from us_project.us_household_income;

select count(id)
from us_project.us_household_income_statistics;

#there is just a small difference in data, because some data has been removed due to missing values or nulls 

#we look for duplicates now on the id
select id, count(id)
from us_project.us_household_income
group by id
having count(id) > 1;

select *
from (
select row_id,
id,
row_number() over(partition by id order by id) row_num
from us_project.us_household_income
) duplicates
where row_num > 1
;

#now we delete the duplicates of row id
delete from us_household_income
where row_id in (
	select row_id
from (
select row_id,
id,
row_number() over(partition by id order by id) row_num
from us_project.us_household_income
) duplicates
where row_num > 1);

#when we run this again there and confirm there are no duplicatesa anymore
select *
from (
select row_id,
id,
row_number() over(partition by id order by id) row_num
from us_project.us_household_income
) duplicates
where row_num > 1
;

-- we check for duplicates also in the other table
select id, count(id)
from us_project.us_household_income_statistics
group by id
having count(id) > 1;   
-- no duplicates here


select State_Name, count(State_Name)
from us_project.us_household_income
group by State_Name;

select *
from us_project.us_household_income_statistics;

update us_project.us_household_income
set State_Name = 'Georgia'
where State_Name = 'georia';

#to recheck
select id, count(id)
from us_project.us_household_income_statistics
group by id
having count(id) > 1; 

update us_project.us_household_income
set State_Name = 'Alabama'
where State_Name = 'alabama';  
-- all state names are fixed now

select distinct State_ab
from us_project.us_household_income
order by 1;

select *
from us_project.us_household_income
where Place = ''
order by 1;

select *
from us_project.us_household_income
where County = 'Autauga County'
order by 1;

#we populate with what looks best
update us_household_income
set Place = 'Autagaville'
where County = 'Autauga County'
and City = 'Vinemont';

#to recheck
select *
from us_project.us_household_income
where County = 'Autauga County'
order by 1;


select Type, count(Type)
from us_project.us_household_income
group by Type
;

update us_household_income
set Type = 'Borough'
where Type = 'Boroughs';

select ALand, AWater
from us_project.us_household_income
where AWater = 0 or AWater = '' or AWater is null;


select ALand, AWater
from us_project.us_household_income
where ALand = 0 or ALand = '' or ALand is null; 

select ALand, AWater
from us_project.us_household_income
where (AWater = 0 or AWater = '' or AWater is null)
and (ALand = 0 or ALand = '' or ALand is null);


select ALand, AWater
from us_project.us_household_income
where (ALand = 0 or ALand = '' or ALand is null);  
#some countries have just water and no land



