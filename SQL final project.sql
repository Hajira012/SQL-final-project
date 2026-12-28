create database bicycle_store;
use bicycle_store;
create table brands(brand_id int primary key,
brand_name varchar(100));

create table categories(category_id int primary key,
category_name varchar(100));

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    brand_id INT,
    category_id INT,
    model_year INT,
    list_price DECIMAL(10,2),

    FOREIGN KEY (brand_id)
    REFERENCES brands(brand_id),

    FOREIGN KEY (category_id)
    REFERENCES categories(category_id));
    
    CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_status INT,
    order_date DATE,
    required_date DATE,
    shipped_date DATE,
    store_id INT,
    staff_id INT);
    
    CREATE TABLE order_items (
    order_id INT,
    item_id INT,
    product_id INT,
    quantity INT,
    list_price DECIMAL(10,2),
    discount DECIMAL(5,2),

    PRIMARY KEY (order_id, item_id),

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id));
    
    show tables;
select * from brands; 
select * from categories;
select * from products;
select * from orders;
select * from order_items;

#Data cleaning
select * from brands where brand_id is null or brand_name is null;
select * from categories where category_id is null or category_name is null;
select * from products where product_id is null or product_name is null or brand_id is null or category_id is null or model_year is null or list_price is null;
select * from orders where order_id is null or customer_id is null or order_status is null or  order_date is null or required_date is null or shipped_date is null or store_id is null or staff_id is null;
select * from order_items where order_id is null or item_id is null or product_id is null or quantity is null or list_price is null or discount is null;
#checked all five tables (brands,ctegories,products,orders,and order items )to identify missing or null values in each column.

SELECT TRIM(brand_name) FROM brands;
SELECT brand_name FROM brands;
SELECT TRIM(category_name) FROM categories;
select category_name from categories;
SELECT TRIM(product_name) FROM products;
SELECT product_name FROM products;
#"I checked the text columns in the brands, categories, and products tables using the TRIM() function, and no unnecessary spaces were found."
#"I checked NULL values in all five tables and identified the missing values without making unnecessary changes."
# data cleaning completed

SELECT COUNT(*) 
FROM brands;
#"I counted the total number of records in the brands table."
SELECT COUNT(*)
FROM categories;
#"I counted the total number of records in the categories table."
SELECT COUNT(*)
FROM products;
#"I counted the total number of records in the products table."
SELECT COUNT(*)
FROM orders;
#"I counted the total number of records in the orders table."
SELECT COUNT(*)
FROM order_items;
#"I counted the total number of records in the order_items table."
#"I counted the total records in all five tables and found 6,674 records."
SELECT MAX(list_price)
FROM products;
#"I used the MAX() function to find the highest product price."
#"The highest product price in the store is 11,999.99."
SELECT MIN(list_price)
FROM products;
#"I used the MIN() function to find the lowest product price."
#"The lowest product price in the store is 89.99."
SELECT AVG(list_price)
FROM products;
#"I used the AVG() function to calculate the average product price."
#"The average price of all products is 1,520."
SELECT brand_id, COUNT(*)
FROM products
GROUP BY brand_id;
#"I used GROUP BY and COUNT() to find the number of products under each brand."
#Insight: Trek has the highest number of products among the brands, with 135 products.
#Recommendation: The store should maintain a good stock of Trek products.

SELECT category_id, COUNT(*)
FROM products
GROUP BY category_id;
#I used GROUP BY and COUNT() to find the number of products in each category.”
#Insight: This query helps identify which product category has the highest and lowest number of products.
#Recommendation: The store should maintain sufficient stock in popular categories and improve the availability of products in less-represented categories.

SELECT product_name, list_price
FROM products
WHERE list_price = 11999.99;
#“I used the MAX() function to find the highest product price and identified the Trek Domane SLR 9 Disc - 2018 as the highest-priced product.”
#Recommendation: The store should focus on promoting premium products to increase revenue.
SELECT products.product_name, brands.brand_name
FROM products
JOIN brands
ON products.brand_id = brands.brand_id;
#“I combined the products and brands tables using JOIN to identify the brand of each product.”
#The store should use brand-wise product information to manage products and organize inventory effectively.
SELECT brands.brand_name,
       SUM(order_items.quantity * order_items.list_price * (1 - order_items.discount)) AS revenue
FROM order_items
JOIN products
ON order_items.product_id = products.product_id
JOIN brands
ON products.brand_id = brands.brand_id
GROUP BY brands.brand_name;
#“I used JOIN and SUM() to calculate the total revenue generated by each brand. Trek generated the highest revenue.”
#The store should focus on promoting Trek products and maintaining sufficient stock.
SELECT MONTH(order_date), COUNT(*)
FROM orders
GROUP BY MONTH(order_date);
#“I used MONTH() and COUNT() to find the monthly order count. April had the highest number of orders with 225.”
#The store should introduce special promotions during months with fewer orders.
SELECT product_id, SUM(quantity) AS total_quantity
FROM order_items
GROUP BY product_id
ORDER BY total_quantity DESC
LIMIT 10;
#“I used SUM(), GROUP BY, ORDER BY, and LIMIT to identify the top 10 best-selling products. Product ID 6 had the highest quantity sold, with 167 units.”
#The store should ensure sufficient stock of the best-selling products.
SELECT products.product_name,
       SUM(order_items.quantity) AS total_quantity
FROM order_items
JOIN products
ON order_items.product_id = products.product_id
GROUP BY products.product_id, products.product_name
ORDER BY total_quantity DESC
LIMIT 10;
#“I used JOIN and GROUP BY to identify the top 10 best-selling products with their names and quantities. The Surly Ice Cream Truck Frameset was the top-selling product with 167 units.”
#The store should maintain the availability of this product to meet customer demand.
SELECT categories.category_name,
SUM(order_items.quantity * order_items.list_price * (1 - order_items.discount)) AS revenue
FROM order_items
JOIN products
ON order_items.product_id = products.product_id
JOIN categories
ON products.category_id = categories.category_id
GROUP BY categories.category_name;
#“I used JOIN and SUM() to calculate the total revenue generated by each category. Mountain Bikes generated the highest revenue.”
#The store should give more attention to Mountain Bikes through marketing and promotional offers.
show create table products;
#1. Trek generated the highest revenue (4.6 million), so the store should maintain sufficient Trek product stock.

#2. Mountain Bikes generated the highest category revenue (2.7 million), so the store should focus more on promoting Mountain Bikes.

#3. April had the highest number of orders (225), so the store should use special offers during low-order months to improve sales.
 