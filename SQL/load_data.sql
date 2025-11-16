SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Data.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, order_date, ship_date, ship_mode,
 customer_id, customer_name, segment,
 country, city, state, postal_code, region,
 product_id, category, sub_category, product_name,
 sales, quantity, discount, profit);
