-- 1. How many restaurants are there of each cuisine?
SELECT cuisine, COUNT(*) AS restaurant_count FROM restaurants GROUP BY cuisine;

-- 2. How many menu items does each restaurant offer? Show restaurant_id and the count
SELECT restaurant_id, COUNT(*) AS menu_item_count FROM menu_items GROUP BY restaurant_id;

-- 3. What is the average menu item price at each restaurant?
SELECT restaurant_id, AVG(price), 2 AS avg_price FROM menu_items GROUP BY restaurant_id;

-- 4. Which restaurant offers the most menu items?
SELECT restaurant_id, COUNT(*) AS item_count FROM menu_items GROUP BY restaurant_id ORDER BY item_count DESC LIMIT 1;

-- 5. How many orders are there of each status?
SELECT status, COUNT(*) FROM orders GROUP BY status;

-- 6. How many orders has each driver delivered? Look at the first row of the results: what does a NULL driver_id mean?
SELECT driver_id, COUNT(*) AS order_count FROM orders GROUP BY driver_id;
-- A NULL driver_id means no driver is assigned or recorded yet.