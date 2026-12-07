--Easy

--select mi.name,mi.restaurant_id from menu_items mi left join  order_items oi on mi.item_id=oi.item_id where oi.quantity IS NULL;

--2

--select o.customer_id, o.order_id from orders o left join reviews rw on rw.order_id=o.order_id where rw.comment IS NULL;

--3
select c.name, c.email, c.customer_id from customers c left join loyalty_accounts la on c.customer_id=la.customer_id where c.customer_id IS NULL;

