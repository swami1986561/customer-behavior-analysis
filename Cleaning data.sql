SELECT * FROM shopping_project.shopping_behavior_data;
SELECT COUNT(*) FROM shopping_behavior_data;
DESCRIBE shopping_behavior_data;
SELECT * FROM shopping_behavior_data
WHERE `Customer ID` IS NULL
OR `Age` IS NULL
OR `Gender` IS NULL
OR `Item Purchased` IS NULL
OR `Category` IS NULL
OR `Purchase Amount (USD)` IS NULL
OR `Location` IS NULL
OR `Season` IS NULL
OR `Review Rating` IS NULL
OR `Subscription Status` IS NULL
OR `Discount Applied` IS NULL
OR `Previous Purchases` IS NULL
OR `Payment Method` IS NULL
OR `Frequency of Purchases` IS NULL;

SELECT * FROM shopping_behavior_data
WHERE `Purchase Amount (USD)` < 0;

SELECT `Customer ID`, COUNT(*)
FROM shopping_behavior_data
GROUP BY `Customer ID`

DROP TABLE fact_sales;
DROP TABLE dim_customer;

CREATE TABLE dim_customer (
customer_id INT,
age INT,
gender TEXT,
subscription_status TEXT,
previous_purchases INT,
frequency_of_purchases TEXT
);

INSERT INTO dim_customer
SELECT DISTINCT
`Customer ID`,
`Age`,
`Gender`,
`Subscription Status`,
`Previous Purchases`,
`Frequency of Purchases`
FROM shopping_behavior_data;

SELECT * FROM dim_customer;

CREATE TABLE fact_sales AS
SELECT
`Customer ID` AS customer_id,
`Item Purchased` AS item_purchased,
`Location` AS location,
`Purchase Amount (USD)` AS purchase_amount,
`Review Rating` AS review_rating,
`Discount Applied` AS discount_applied,
`Payment Method` AS payment_method
FROM shopping_behavior_data;

CREATE VIEW single_customer_view AS
SELECT
`Customer ID` AS customer_id,
COUNT(*) AS total_orders,
SUM(`Purchase Amount (USD)`) AS total_spent,
AVG(`Purchase Amount (USD)`) AS avg_purchase_amount,
AVG(`Review Rating`) AS avg_review_rating,
MAX(`Previous Purchases`) AS previous_purchases,
MAX(`Subscription Status`) AS subscription_status
FROM shopping_behavior_data
GROUP BY `Customer ID`;

SELECT * FROM single_customer_view;
DROP TABLE dim_location;
DROP TABLE dim_product;

