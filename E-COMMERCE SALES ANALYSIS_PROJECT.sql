/*
1. Introduction to Databases & SQL
2. SELECT, WHERE, ORDER BY(Clause)
3. Joins — INNER, LEFT, RIGHT, FULL
4. Aggregations — COUNT, SUM, AVG, GROUP BY, HAVING(Functions)
5. Subqueries — Correlated & Non-Correlated
6. Common Table Expressions (CTE)
7. Window Functions — ROW_NUMBER, RANK
8. Views, Indexing & Query Optimization,Constraints
*/


-- STEP 1 -- DATABASE CREATEION

CREATE database	 E_COMMERCE_PROJECT;

USE E_COMMERCE_PROJECT;

-- STEP 2 -- DISPLAY ALL TABLES

SELECT COUNT(*) AS CUSTOMER_COUNT FROM customers;
SELECT COUNT(*) AS ORDER_ITEM_COUNT FROM order_items;
SELECT COUNT(*) AS ORDERS_COUNT  FROM orders;
SELECT COUNT(*) AS PRODUCT_COUNT FROM products;
SELECT COUNT(*) AS PAYMENT_COUNT FROM payments;

-- STEP -3 DESCRIBE ALL COLUMNS IN ALL TABLE

desc customers;
desc orders;
desc order_items;
desc products;
desc payments;

-- ALTER FOR DATA TYPES CHANGE IN ALL TABLES

ALTER TABLE customers
modify COLUMN customer_id VARCHAR(15);

ALTER TABLE customers
modify COLUMN customer_unique_id VARCHAR(15);

SELECT * FROM customers;

/* Requirement 1
Total number of customers */

-- records for employee_table


SELECT COUNT(*) AS Total_Customers FROM CUSTOMERS;

/* 
Requirement 2
Total number of orders. */

select count(*) as Total_orders from orders;

/* Requirement 3
Total revenue generated.*/

select round(sum(payment_value)) as Total_revenue from payments; -- round if it is 5 or 5 above add one more number before decimal point and remove after decimal vaues

/* Requirement 4
Average payment amount.*/

select floor(avg(payment_value)) as Avg_payment from payments; -- floor only remove decimal point and valuse without adding number 

select ceil(avg(payment_value)) as Avg_payment from payments; -- compulsary add one more number while removing decimal points & numbers

select round((avg(payment_value))) as Avg_payment from payments;

/* Requirement 5
Top 10 customers by total spending.*/

select c.customer_unique_id,sum(p.payment_value) as Total_spending
from customers c
JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
JOIN PAYMENTS P
ON P.ORDER_ID = O.ORDER_ID
GROUP BY c.customer_unique_id
ORDER BY Total_spending desc
LIMIT 10;

/*
Requirement 6
Top 10 best-selling products.*/

SELECT Oi.product_id,count(*) as total_sold
from order_items oi
group by  Oi.product_id
order by total_sold desc
limit 10;

select * from order_items;

/* Requirement 7
Monthly sales trend.*/

select year(order_purchase_timestamp) as year,
month(order_purchase_timestamp) as month,
count(order_id) as TOTAL_ORDERS
FROM ORDERS
group by YEAR,MONTH
ORDER BY YEAR,MONTH;

/* Requirement 8
Orders by status.*/

SELECT ORDER_STATUS,COUNT(ORDER_ID) AS TOTAL_ORDERS
FROM ORDERS
GROUP BY ORDER_STATUS
ORDER BY TOTAL_ORDERS ASC;

/* Requirement 9
Revenue by payment type.*/

SELECT PAYMENT_TYPE,round(SUM(PAYMENT_VALUE)) AS Total_revenue
from payments
group by PAYMENT_TYPE
order by Total_revenue desc;

/* Requirement 10
Customers with more than one order.*/

select c.customer_unique_id, count(o.order_id) as Total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_unique_id
having Total_orders > 1;

/* Requirement 11
Products that were never sold.*/

select p.product_id,p.product_name
from products p
left join order_items oi
on p.product_id = oi.product_id
where oi.order_id is null;

/* Requirement 12
Highest payment made.*/

select * from payments
where payment_value =
(select max(payment_value) from payments);

















