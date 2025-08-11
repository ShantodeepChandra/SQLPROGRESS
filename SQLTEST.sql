use Examtest;
CREATE TABLE order_items (
    order_id        VARCHAR(50)   NOT NULL, -- unique identifier of the order
    restaurant_id   VARCHAR(50)   NOT NULL, -- restaurant from which ordered
    item_id         VARCHAR(50)   NOT NULL, -- food item ID
    item_name       VARCHAR(200)  NOT NULL, -- name of the food item
    quantity        INT           NOT NULL, -- number of units ordered
    price_per_unit  DECIMAL(10,2) NOT NULL, -- price of one unit
    PRIMARY KEY (order_id, item_id)
);
INSERT INTO order_items (order_id, restaurant_id, item_id, item_name, quantity, price_per_unit) VALUES
('1001', 'R001', 'I001', 'Veg Burger', 2, 100.00),
('1002', 'R002', 'I002', 'Chicken Roll', 1, 150.00),
('1003', 'R001', 'I001', 'Veg Burger', 1, 100.00),
('1004', 'R003', 'I003', 'Paneer Pizza', 3, 200.00),
('1005', 'R001', 'I004', 'French Fries', 2, 80.00),
('1006', 'R002', 'I002', 'Chicken Roll', 2, 150.00);

select * from order_items;

-- Task1 : Write a query to get the top 3 restaurants by total revenue generated.
SELECT restaurant_id,
       SUM(quantity * price_per_unit) AS total_revenue
FROM order_items
GROUP BY restaurant_id
ORDER BY total_revenue DESC
LIMIT 3;

-- Task2 : Write a query to get the top 3 food items by total revenue across all restaurants.
SELECT item_name,
       SUM(quantity * price_per_unit) AS total_revenue
FROM order_items
GROUP BY item_name
ORDER BY total_revenue DESC
LIMIT 3;

-- Task3: Top 3 restaurants by number of orders placed
SELECT restaurant_id,
       COUNT(DISTINCT order_id) AS total_orders
FROM order_items
GROUP BY restaurant_id
ORDER BY total_orders DESC
LIMIT 3;

-- Task4: Top 3 food items by number of times ordered (distinct orders)
SELECT item_name,
       COUNT(DISTINCT order_id) AS orders_placed
FROM order_items
GROUP BY item_name
ORDER BY orders_placed DESC
LIMIT 3;





