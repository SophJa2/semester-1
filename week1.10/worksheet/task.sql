-- W1
--select m.membership, count(t.trip_id) as number_of_trips, round(sum(t.cost),2) as total_cost_of_trips from members m join trips t on t.member_id=m.member_id group by m.member_id order by number_of_trips desc;

-- W2

--select m.first_name,m.last_name, count(t.trip_id) as number_of_trips from members m join trips t on m.member_id=t.member_id group by m.member_id having number_of_trips > 10 order by number_of_trips, m.last_name desc;

-- W3

--select t.trip_id,m.last_name,t.start_station,t.duration_mins from trips t join members m on m.member_id=t.member_id where t.duration_mins > 60 order by t.duration_mins;

-- W4
--For every station where more than 5 trips started in November 2026, show:

--1. the station's name
--2. the number of trips that started there in November 2026 
--Show **the busiest station first**. If two stations have the same number of trips, sort them by **station name, A to Z**.

select s.name, count(t.trip_id) as num_of_trips_november from stations s join trips t on s.station_id=t.start_station where (t.start_time like '2026-11%') group by s.name having count(t.trip_id) > 5 order by num_of_trips_november desc,s.name asc;

-- W5
--For every member who has spent more than £50 in total on trips using electric bikes, show:

--1. their last name
--2. that total, rounded to 2 decimal places

--Show **the biggest spender first**.
select m.last_name, sum(t.cost) as total_cost from members m join trips t on t.member_id=m.member_id join bikes b on b.bike_id=t.bike_id where b.bike_type='electric' group by m.member_id having total_cost > 50 order by total_cost desc;