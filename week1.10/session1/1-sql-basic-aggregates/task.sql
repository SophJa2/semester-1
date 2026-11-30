select count(*) as TotalOrders from orders;
select round(sum(delivery_fee)) as TotalDeliveryFees from orders;
select max(price) as HighestPrice from menu_items;
select count(*) from menu_items where price = 15.95;
select restaurant_id, count(item_id) as countItem from menu_items group by restaurant_id;
select restaurant_id from menu_items where item_id is null;


--1. How many restaurants does Leeds Eats have?
select count(*) from restaurants;

--2. What is the most expensive menu item's price? And the cheapest?
select item_id,name, max(price) from menu_items;
select name, min(price) from menu_items;

--3. What is the average rating of an order? Round it to 2 decimal places and name the column sensibly.
select round(avg(rating),2) as average_rating, order_id from reviews ;
-- 4. How many menu items are vegetarian?

select count(*) from menu_items where is_vegetarian = 1;
-- 5. What is the total of all delivery fees Leeds Eats has charged?

-- 6. How many orders were placed in November 2026?

-- 7. SELECT COUNT(*), COUNT(phone) FROM customers; Will the two numbers be the same? What does the difference tell you?

-- 8. Stretch: How many different cuisines are there? (Hint: DISTINCT
select count(distinct(cuisine)) as cuisine from restaurants;

