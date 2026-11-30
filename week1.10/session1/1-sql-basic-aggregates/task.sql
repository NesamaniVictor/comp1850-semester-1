-- 1. How many restaurants does Leeds Eats have?
SELECT COUNT (*) AS total_restuarants FROM restaurants;

-- 2. What is the most expensive menu item's price? And the cheapest?
SELECT MAX(price) AS most_expensive_menu_items FROM menu_items;
SELECT MIN(price) AS cheapest_menu_items FROM menu_items;

-- 3. What is the average rating of an order? Round it to 2 decimal places and name the column sensibly
SELECT ROUND(AVG(rating), 2) AS avg_price FROM reviews;

-- 4. How many menu items are vegetarian?
SELECT COUNT(*) AS veg_items FROM menu_items WHERE is_vegetarian = 1;

-- 5. What is the total of all delivery fees Leeds Eats has charged?
SELECT ROUND(SUM(delivery_fee), 2) AS total_fees FROM orders;

-- 6. How many orders were placed in November 2026?
SELECT COUNT(*) AS november_2026_orders FROM orders WHERE order_date BETWEEN '2026-11-01' AND '2026-11-30 23:59:59';
