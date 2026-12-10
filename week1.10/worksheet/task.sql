-- W1
select m.membership, count(t.trip_id) as number_of_trips, round(sum(t.cost),2) as total_cost_of_trips from members m join trips t on t.member_id=m.member_id group by m.membership order by number_of_trips desc;

-- W2

select m.first_name,m.last_name, count(t.trip_id) as number_of_trips from members m join trips t on m.member_id=t.member_id group by m.member_id having number_of_trips > 10 order by number_of_trips desc, m.last_name asc;

-- W3

select t.trip_id,m.last_name,s.name,t.duration_mins from trips t join members m on m.member_id=t.member_id join stations s on t.start_station=s.station_id where t.duration_mins > 60 order by t.duration_mins desc;

-- W4

select s.name, count(t.trip_id) as num_of_trips_november from stations s join trips t on s.station_id=t.start_station where (t.start_time like '2026-11%') group by s.name having count(t.trip_id) > 5 order by num_of_trips_november desc,s.name asc;

-- W5

select m.last_name, round(sum(t.cost),2) as total_cost from members m join trips t on t.member_id=m.member_id join bikes b on b.bike_id=t.bike_id where b.bike_type='electric' group by m.member_id having total_cost > 50 order by total_cost desc;