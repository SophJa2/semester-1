-- W1
--select m.membership, count(t.trip_id) as number_of_trips, round(sum(t.cost),2) as total_cost_of_trips from members m join trips t on t.member_id=m.member_id group by m.member_id order by number_of_trips desc;

-- W2
--For every member who has taken more than 10 trips, show:

--1. their first name
--2. their last name
--3. their number of trips

--Show the member with **the most trips first**. If two members have the same number of trips, sort them by **last name, A to Z**.
--select m.first_name,m.last_name, count(t.trip_id) as number_of_trips from members m join trips t on m.member_id=t.trip_id order by number_of_trips, m.last_name desc;

-- W3
--1. the trip ID
--2. the last name of the member who took it
--3. the name of the station it **started** from
--4. its duration in minutes

--Show **the longest trip first**.
--select t.trip_id,m.last_name,t.start_station,t.duration_mins from trips t join members m on m.member_id=t.member_id order by t.duration_mins;
-- W4
--For every station where more than 5 trips started in November 2026, show:

--1. the station's name
--2. the number of trips that started there in November 2026

--Show **the busiest station first**. If two stations have the same number of trips, sort them by **station name, A to Z**.

-- W5
--For every member who has spent more than £50 in total on trips using electric bikes, show:

--1. their last name
--2. that total, rounded to 2 decimal places

--Show **the biggest spender first**.
--put comma in order by 