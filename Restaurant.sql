use restaurant_db;

-- Objective 1: Explore the menu_items Table

-- View the menu_items table and find the number of items on the menu

SELECT * FROM menu_items;

SELECT count(*) AS Total_Items FROM menu_items;

-- What are the least and most expensive items on the menu?

(
    SELECT item_name, price, 'Least Expensive' AS category
    FROM menu_items
    ORDER BY price ASC
    LIMIT 1
)

UNION ALL

(
    SELECT item_name, price, 'Most Expensive' AS category
    FROM menu_items
    ORDER BY price DESC
    LIMIT 1
);

-- How many Italian dishes are on the menu

SELECT COUNT(*) AS No_of_Italian_Dishes
FROM menu_items
WHERE category like '%Italian%';

-- What are the least and most expensive Italian dishes on the menu?

( SELECT item_name, price, 'Least Expensive' AS cost
FROM menu_items 
WHERE category like '%Italian%'
ORDER BY price ASC
LIMIT 1
)

UNION ALL

( SELECT item_name, price, 'Most Expensive' AS cost
FROM menu_items
WHERE category like '%Italian%'
ORDER BY price DESC
LIMIT 1
);

-- How many dishes are in each category?

SELECT category, count(*) AS Total_No_of_Dishes
FROM menu_items
GROUP BY category;

-- What is the average dish price within each 

SELECT category, AVG(price) AS Average_Price
FROM menu_items
GROUP BY category;

-- Objective 2: Explore the order_details Table

-- View the order_details table and find the date range of the table

select * from order_details;

select min(order_date), max(order_date) from order_details;

-- How many orders were made within this date range?

select count(distinct order_id) from order_details;

-- How many items were ordered within this date range?

select count(*) as total_items_ordered from order_details;

-- Which orders had the most number of items? 

SELECT order_id, count(item_id) as No_of_orders
from order_details 
group by order_id
order by No_of_orders desc;

-- How many orders had more than 12 items?

select count(*) from
(SELECT order_id, count(item_id) as No_of_orders
from order_details 
group by order_id
having No_of_orders > 12) As No_Orders;

-- Objective 3: Analyze Customer Behavior 

-- Combine the menu_items and order_details tables into a single table

select * 
from order_details od 
join menu_items mi 
on od.item_id = mi.menu_item_id ;

-- What were the least and most ordered items and what categories the least and most ordered items were in

(select mi.item_name, mi.category, count(od.order_details_id) as no_ordered, 'Most Ordered' as frequency
from order_details od 
join menu_items mi 
on od.item_id = mi.menu_item_id
group by mi.item_name, mi.category
order by no_ordered desc 
limit 1)

Union all

(select mi.item_name, mi.category, count(od.order_details_id) as no_ordered, 'Least Ordered' as frequency
from order_details od 
join menu_items mi 
on od.item_id = mi.menu_item_id
group by mi.item_name, mi.category
order by no_ordered asc 
limit 1);

-- Find the top five orders that spent the most money

select od.order_id, sum(price) as total_spending
from order_details od 
join menu_items mi 
on od.item_id = mi.menu_item_id 
group by od.order_id
order by total_spending desc
limit 5;

-- View the details of the highest-spend order and gather insights 
-- details
select * 
from order_details od 
join menu_items mi 
on od.item_id = mi.menu_item_id
where order_id = 440 ;

-- insights
select mi.category, mi.item_name, sum(price) as total_spend,  count(item_id) as no_ordered
from order_details od 
join menu_items mi 
on od.item_id = mi.menu_item_id
where order_id = 440 
group by mi.category, mi.item_name ;

-- View the details of the top five highest-spend orders and gather insights

select mi.category, od.order_id, sum(price) as total_spend,  count(item_id) as no_ordered
from order_details od 
join menu_items mi 
on od.item_id = mi.menu_item_id
where order_id in (440, 2075, 1957, 330, 2675) 
group by mi.category, od.order_id ;






