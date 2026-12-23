select *from flights;

-- Q1. Find the month with most number of flights.
select monthname(Date_of_Journey),count(*) from flights
group by monthname(Date_of_Journey)
order by count(*) desc
limit 1;

-- Q2. Which weekday has most costly flights.
select dayname(Date_of_Journey),max(price) from flights
group by dayname(Date_of_Journey)
order by max(price) desc;

-- Q3. Find no. of IndiGo flights every month.
select monthname(Date_of_Journey),count(*) from flights
where Airline = 'IndiGo'
group by monthname(Date_of_Journey);

-- Q4. Find list of all flights that depart between 10AM and 2PM from Banglore to Delhi.
select * from flights
where source = 'Banglore' and Destination = 'Delhi' and
time(Dep_time)>'10:00' and time(Dep_time)<'14:00';

-- Q5. Find the number of flights departing on weekends from Bangalore
select dayname(Date_of_Journey),count(*) from flights
where dayname(Date_of_Journey) in ('Saturday','Sunday') and Source = 'Banglore'
group by dayname(Date_of_Journey);

-- Q6. Calculate the arrival time for all flights by adding the duration to the departure time.

# Feature Engineering - creating a new meaningful variable
alter table flights  
add column Dep_DateTime datetime, -- adding a new column with departure date and time.
add column Duration_in_Min int; 

update flights
set Dep_DateTime = str_to_date(concat(Date_of_Journey,' ',Dep_Time),'%Y-%m-%d %H:%i');

update flights
set Duration_in_Min = 
(case

when duration LIKE '%h%' then
cast(replace(substring_index(duration, 'h', 1), 'h', '')as unsigned) * 60 + case when duration like '%m%' then cast(replace(substring_index(duration, ' ', -1), 'm', '') as unsigned) else 0 end

when duration like '%m%' then   -- whem duration is in only m
cast(replace(duration, 'm', '') as unsigned) else 0

end);
alter table flights
add column Arrival datetime;

update flights
set arrival = adddate(dep_datetime,interval duration_in_min minute);

-- Now answering the actual Q6
select time(arrival) from flights;

-- Q7. Calculate the arrival date for all the flights
select date(arrival) from flights;

-- Q8. Find the numbers of flights which travel on multiple dates
select source,destination,count(distinct date_of_journey) as Total_Flights from flights
group by source,destination
order by Total_flights desc;

-- Q9. Calculate the average duration of flights between all city pairs
select source,destination,avg(duration_in_min)/60 as Hours from flights
group by source,destination;

-- Q10. Find all direct flights which departed before midnight and arrived after midnight.
select * from flights
where Total_stops = 'non-stop' and date(date_of_journey)<date(arrival);

-- Q11. Find quarter wise number of flights for each airline.
select airline,quarter(date_of_journey),count(*) as Number_of_Flights from flights
group by airline,quarter(date_of_journey);

-- Q12. Average time duration for flights that have 1 stop or more than 1 stops
with CTE1 as (
select  
case when Total_stops = '1 stop' then '1 Stop'
when Total_stops = 'non-stop' then 'Non-Stop'
else 'More than 1 Stop' end as Stoppage,
Duration_in_min
from flights )

select Stoppage,avg(Duration_in_Min)/60 as Hours from CTE1
group by stoppage;

-- Q13. Find all Air-India flights in date range from 23 Jan 2019 to 30 Jan 2019 originating from Delhi.
select *from flights
where source = 'Delhi' and date(date_of_journey) between '2019-03-01' and '2019-03-10';

-- Q14. Find the longest flight of each airline.
select airline, time_format(sec_to_time(max(duration_in_min)*60),'%hh %im') as Longest_Time from flights
group by airline
order by Longest_Time desc;

-- Q15. Find all the pair of cities having average time duration > 3 hours.
select source,destination,
time_format(sec_to_time(avg(duration_in_min)*60),'%hh %im') as Time from flights
group by source,destination
having avg(duration_in_min)>180;

-- Q16.Find the day-wise distribution of Bangalore–Delhi flights across four departure slots: 
--     12 AM–6 AM, 6 AM–12 PM, 12 PM–6 PM, and 6 PM–12 AM."
select dayname(date_of_journey),
sum(case when hour(dep_datetime) between 0 and 5 then 1 else 0 end) as '12AM TO 6AM',
sum(case when hour(dep_datetime) between 6 and 11 then 1 else 0 end) as '6AM TO 12PM',
sum(case when hour(dep_datetime) between 12 and 17 then 1 else 0 end)as '12PM TO 6PM',
sum(case when hour(dep_datetime) between 18 and 23 then 1 else 0 end) AS '6PM TO 12AM'
from flights
where source = 'Banglore' and Destination = 'Delhi'
group by dayname(date_of_journey);

-- Q17. "Find the day-wise average ticket prices of Bangalore–Delhi flights across four departure slots: 
--        12 AM–6 AM, 6 AM–12 PM, 12 PM–6 PM, and 6 PM–12 AM."
select dayname(date_of_journey),
avg(case when hour(dep_datetime) between 0 and 5 then price else null end) as '12AM TO 6AM',
avg(case when hour(dep_datetime) between 6 and 11 then price else null end) as '6AM TO 12PM',
avg(case when hour(dep_datetime) between 12 and 17 then price else null end) as '12PM TO 6PM',
avg(case when hour(dep_datetime) between 18 and 23 then price else null end) as '6PM TO 12AM'
from flights
where source = 'Banglore' and Destination = 'Delhi'
group by dayname(date_of_journey);