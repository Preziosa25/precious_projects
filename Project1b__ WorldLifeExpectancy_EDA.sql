#EXPLORATORY DATA ANALYSIS

USE world_life_expectancy;

select * 
from world_life_expectancy
;

#HOW HAS COUNTRY DONE OVER 15 YEARS IN REGARDS TO LIFE EXPECTANCY?
#LOWEST AND HIGHEST OF EACH COUNTRY

select Country, min(`Life expectancy`),  max(`Life expectancy`)
from world_life_expectancy
group by Country
order by Country DESC
;

#THERE ARE SOME BLANKS or zeros
select Country, min(`Life expectancy`),  max(`Life expectancy`)
from world_life_expectancy
group by Country
having min(`Life expectancy`) <> 0
and max(`Life expectancy`) <> 0
order by Country DESC
;

#we try to find the difference
select Country, min(`Life expectancy`),  
max(`Life expectancy`),
round (max(`Life expectancy`) - min(`Life expectancy`), 1) as Life_Increase_15_Years
from world_life_expectancy
group by Country
having min(`Life expectancy`) <> 0
and max(`Life expectancy`) <> 0
order by Life_Increase_15_Years desc
;

select Country, min(`Life expectancy`),  
max(`Life expectancy`),
round (max(`Life expectancy`) - min(`Life expectancy`), 1) as Life_Increase_15_Years
from world_life_expectancy
group by Country
having min(`Life expectancy`) <> 0
and max(`Life expectancy`) <> 0
order by Life_Increase_15_Years asc
;


#average life expectance for each year?
SELECT Year, round(avg(`Life expectancy`), 2)
from world_life_expectancy
where `Life expectancy` <> 0
and `Life expectancy` <> 0
group by Year
order by Year
;


select * 
from world_life_expectancy
;

#WE CAN WORK ON CORRELATION
#DOES GBP HAVE A CORRELATION WITH LIFE EXPECTANCY?

select Country, `Life expectancy`, GDP
from world_life_expectancy
;

select Country, round(AVG(`Life expectancy`), 2) as Life_Exp, round(avg(GDP),1) as GDP
from world_life_expectancy
group by Country
order by Life_Exp asc
;  
#there are soo many zeros which need working on


select Country, round(AVG(`Life expectancy`), 2) as Life_Exp, round(avg(GDP),1) as GDP
from world_life_expectancy
group by Country
having Life_Exp > 0
and GDP > 0
order by GDP asc
;   
-- lower gdp means lower life expectancy and vice versa


select Country, round(AVG(`Life expectancy`), 2) as Life_Exp, round(avg(GDP),1) as GDP
from world_life_expectancy
group by Country
having Life_Exp > 0
and GDP > 0
order by GDP desc
;    
-- THERE IS CLEARLY A POSITIVE CORRELATION BETWEEN GDP AND LIFE EPXPECTANCY


select 
case 
	when GDP >= 1500 then 1 
    else 0
end High_GDP_Count
from world_life_expectancy
;  
-- the ones over 1500 are 1 and the ones below are 0

select 
sum(case 
	when GDP >= 1500 then 1 
    else 0
end) High_GDP_Count
from world_life_expectancy
;   
-- this shows how many rows


select 
(sum(case when GDP >= 1500 then 1 else 0 end)) High_GDP_Count,
avg(case when GDP >= 1500 then `Life expectancy` else null end)  High_GDP_Life_expectancy
from world_life_expectancy
;   
-- it has also calculated the highest life expectancy based upon the dp count above 1500

#we can do inverse
select 
(sum(case when GDP >= 1500 then 1 else 0 end)) High_GDP_Count,
avg(case when GDP >= 1500 then `Life expectancy` else null end)  High_GDP_Life_expectancy,
(sum(case when GDP <= 1500 then 1 else 0 end)) Low_GDP_Count,
avg(case when GDP <= 1500 then `Life expectancy` else null end)  Low_GDP_Life_expectancy
from world_life_expectancy
;       
-- there is a high correlation between gdp and life expectancy clearly from this data alone

#you can do this above process with every other column as well


#let us see the the average life expectancy between statuses
select Status, round(avg(`Life expectancy`),1)
from world_life_expectancy
group by Status
;

select Status, count(distinct Country)
from world_life_expectancy
group by Status
; 
-- there are mostly developing countries

select Status, round(avg(`Life expectancy`),1), count(distinct Country)
from world_life_expectancy
group by Status
;

#WE WANT TO COMPARE BMI BASED UPON COUNTRY AND LIFE EXPECTANCY
select Country, round(AVG(`Life expectancy`), 2) as Life_Exp, round(avg(BMI),1) as BMI
from world_life_expectancy
group by Country
having Life_Exp > 0
and BMI > 0
order by BMI desc
;     


select Country, round(AVG(`Life expectancy`), 2) as Life_Exp, round(avg(BMI),1) as BMI
from world_life_expectancy
group by Country
having Life_Exp > 0
and BMI > 0
order by BMI asc
;   
-- lower BMI lower life epxectancy


#how many people die each year in each ocntry and difference in it compared to life expectancy
#we do a ROLLING TOTAL
select Country, 
`Life expectancy`, 
`Adult Mortality`,
SUM(`Adult Mortality`) OVER(partition by Country order by Year) as Rolling_Total
from world_life_expectancy
;


select * 
from world_life_expectancy
;

select Country, 
`Life expectancy`, 
`Adult Mortality`,
SUM(`Adult Mortality`) OVER(partition by Country order by Year) as Rolling_Total
from world_life_expectancy
where Country like '%United%'
;

