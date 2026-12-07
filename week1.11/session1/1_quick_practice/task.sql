select d.name from drivers d left join orders o on o.driver_id=d.driver_id where o.status != 'delivered';

--2

select mi.item_id, mi.name from menu_items mi left join order_items oi on mi.item_id=oi.item_id where oi.item_id IS NULL;

--3
select rw.review_id,rw.rating from reviews rw left join orders o on o.order_id=rw.order_id where comment IS NULL;

