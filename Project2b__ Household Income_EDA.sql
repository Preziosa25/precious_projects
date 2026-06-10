#EDA

use us_household_income_statistics;

use us_household_income;

select *
from us_project.us_household_income;

select *
from us_project.us_household_income_statistics;

#which state has the most number of land and water?
select State_Name, AWater, ALand
from us_project.us_household_income;

select State_Name, SUM(AWater), SUM(ALand)
from us_project.us_household_income
group by State_Name
order by 2 desc;

select State_Name, SUM(AWater), SUM(ALand)
from us_project.us_household_income
group by State_Name
order by 3 desc;     
#order by third column

#top 10 largest states by land
select State_Name, SUM(AWater), SUM(ALand)
from us_project.us_household_income
group by State_Name
order by 2 desc
limit 10; 

#top 10 largest states by water
select State_Name, SUM(AWater), SUM(ALand)
from us_project.us_household_income
group by State_Name
order by 3 desc
limit 10; 

#we want to join tables to work on income
select *
from us_project.us_household_income u
right join us_project.us_household_income_statistics us
	on u.id = us.id
where u.id is null;  
-- we can delete this data if not needed

-- we get to do the inner join just here
select *
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
;

#we look for where mean is not equal to zero bcs there are some missing values and use what we have that is completed
select *
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
where Mean <> 0;

select u.State_Name, County, Type, `Primary`, Mean, Median
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
where Mean <> 0;

#we work on income based upon states
select u.State_Name, round(avg(Mean),1), round(avg(Median),1)
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
	where Mean <> 0
group by u.State_Name
order by 2
limit 5;  
-- top 5 state names


select u.State_Name, round(avg(Mean),1), round(avg(Median),1)
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
	where Mean <> 0
group by u.State_Name
order by 2 desc
limit 5; 

select u.State_Name, round(avg(Mean),1), round(avg(Median),1)
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
	where Mean <> 0
group by u.State_Name
order by 3 desc   
limit 5;   
-- 3 is for the column number

select Type, round(avg(Mean),1), round(avg(Median),1)
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
	where Mean <> 0
group by Type
order by 2 desc   
limit 20; 

select Type, count(Type), round(avg(Mean),1), round(avg(Median),1)
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
	where Mean <> 0
group by Type
order by 3 desc   
limit 20; 

select Type, count(Type), round(avg(Mean),1), round(avg(Median),1)
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
	where Mean <> 0
group by Type
order by 4 desc   
limit 20; 

#we will see what states have communities
select *
from us_project.us_household_income
where Type = 'Community'
;

-- or 
select State_Name
from us_project.us_household_income
where Type = 'Community'
;

#you cna filter out Types columns outliers and disply only ones that have enough counts
select Type, count(Type), round(avg(Mean),1), round(avg(Median),1)
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
	where Mean <> 0
group by Type
having count(Type) > 100
order by 4 desc   
limit 20; 

select *
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
;

#we want to look at city, state and salary
select u.State_Name, City, round(avg(Mean),1)
from us_project.us_household_income u
inner join us_project.us_household_income_statistics us
	on u.id = us.id
group by u.State_Name, City
order by round(avg(Mean),1) desc;
;



