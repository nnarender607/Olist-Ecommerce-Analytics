/* ============================================================

   PROJECT NAME: OLIST E-COMMERCE ANALYTICS USING MYSQL

   ------------------------------------------------------------
   MAIN OBJECTIVE OF THE PROJECT:

   The main objective of this project is to analyze Olist
   e-commerce data using MySQL to understand customer purchasing
   behavior, payment patterns, product delivery performance and
   customer satisfaction.

   By analyzing multiple datasets and calculating five key
   performance indicators (KPIs), this project aims to generate
   meaningful business insights that support better
   business decision-making.

   ------------------------------------------------------------
   WHAT IS THE USE OF THIS PROJECT?

   1. PAYMENT ANALYSIS:
      Compare payment statistics between weekdays and weekends
      to understand customer payment behavior.

   2. CUSTOMER SATISFACTION ANALYSIS:
      Identify orders that received 5-star reviews and were
      paid using credit cards.

   3. DELIVERY PERFORMANCE ANALYSIS:
      Calculate the average delivery time for Pet Shop
      category orders.

   4. CUSTOMER AND PAYMENT VALUE ANALYSIS:
      Analyze average product prices and payment values for
      customers from Sao Paulo city.

   5. SHIPPING AND REVIEW ANALYSIS:
      Understand the relationship between shipping days
      and customer review scores.

   ------------------------------------------------------------
   HOW THIS PROJECT IS USEFUL:

   - Helps understand customer purchasing behavior.
   - Helps analyze payment patterns.
   - Helps evaluate delivery performance.
   - Helps identify customer satisfaction levels.
   - Helps analyze product prices and payment values.
   - Converts raw e-commerce data into useful business insights.
   - Supports better business decision-making.

   ------------------------------------------------------------
   

/* ------------------------------------------------------------
   DATABASE CREATION AND SELECTION

   Create the project database and select it before performing
   data verification, data preparation and KPI analysis.
   ------------------------------------------------------------ */

CREATE DATABASE ECOMMERCE_ANALYTICS;
USE ECOMMERCE_ANALYTICS;

-- Display all tables available in the selected database

SHOW tables;

-- verify the total number of records/rows in each table and retrieve all the tables data

select count(*)  as total_customers
from olist_customers_dataset;

select * from olist_customers_dataset;

select count(*) as total_orders 
from olist_orders_dataset;

select * from olist_orders_dataset;

select count(*) as total_items
 from olist_order_items_dataset;
 
 select * from  olist_order_items_dataset;
 
 select count(*) as total_reviews
 from  olist_order_reviews_dataset;
 
 select * from olist_order_reviews_dataset;
 
select count(*) as total_payments
from olist_order_payments_dataset;

select * from olist_order_payments_dataset;

select count(*) as total_products
 from olist_products_dataset;
 
select *from olist_products_dataset;
  
select count(*)as total_sellers
 from olist_sellers_dataset;
 
 select * from  olist_sellers_dataset;
 
select count(*) as total_product_category
from product_category_name_translation ;

select * from  product_category_name_translation;

select count(*) as totaL_geolocation_data
 from  olist_geolocation_dataset; 
 
select * from  olist_geolocation_dataset;


describe olist_customers_dataset;

-- change the datatypes(order_id,customer_id) and adding primary keys 
-- And make the relationship of all Tables

ALTER TABLE olist_customers_dataset
MODIFY customer_id VARCHAR(50) NOT NULL;

ALTER TABLE olist_orders_dataset
MODIFY customer_id VARCHAR(50) NOT NULL;

ALTER TABLE olist_order_reviews_dataset
MODIFY review_id VARCHAR(50) NOT NULL;

ALTER TABLE olist_products_dataset
MODIFY product_id VARCHAR(50) NOT NULL;


ALTER TABLE olist_order_items_dataset
MODIFY product_id VARCHAR(50) NOT NULL;


ALTER TABLE olist_customers_dataset
ADD PRIMARY KEY (customer_id);

ALTER TABLE olist_orders_dataset
ADD PRIMARY KEY (order_id);

ALTER TABLE olist_order_items_dataset
ADD PRIMARY KEY (order_id, order_item_id);

ALTER TABLE olist_order_payments_dataset
ADD PRIMARY KEY (order_id, payment_sequential);


ALTER TABLE olist_products_dataset
ADD PRIMARY KEY (product_id);



describe olist_customers_dataset;
describe olist_orders_dataset;
describe olist_order_items_dataset;
describe olist_order_reviews_dataset;
DESCRIBE olist_order_payments_dataset;

ALTER TABLE olist_orders_dataset
MODIFY customer_id VARCHAR(50) NOT NULL;

ALTER TABLE olist_orders_dataset
MODIFY order_id VARCHAR(50) NOT NULL;

ALTER TABLE olist_order_items_dataset
MODIFY order_id VARCHAR(50) NOT NULL;

ALTER TABLE olist_order_payments_dataset
MODIFY order_id VARCHAR(50) NOT NULL;

ALTER TABLE olist_order_reviews_dataset
MODIFY order_id VARCHAR(50) NOT NULL;

ALTER TABLE olist_sellers_dataset
MODIFY seller_id VARCHAR(50) NOT NULL;

ALTER TABLE olist_order_items_dataset
MODIFY seller_id VARCHAR(50) NOT NULL;

ALTER TABLE olist_products_dataset
MODIFY product_category_name VARCHAR(100);

ALTER TABLE product_category_name_translation
MODIFY product_category_name VARCHAR(100) NOT NULL;


ALTER TABLE olist_orders_dataset
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (customer_id)
REFERENCES olist_customers_dataset(customer_id);

ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_items_orders
FOREIGN KEY (order_id)
REFERENCES olist_orders_dataset(order_id);

ALTER TABLE olist_order_payments_dataset
ADD CONSTRAINT fk_payments_orders
FOREIGN KEY (order_id)
REFERENCES olist_orders_dataset(order_id);

ALTER TABLE olist_order_reviews_dataset
ADD CONSTRAINT fk_reviews_orders
FOREIGN KEY (order_id)
REFERENCES olist_orders_dataset(order_id);

ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_items_products
FOREIGN KEY (product_id)
REFERENCES olist_products_dataset(product_id);

ALTER TABLE olist_sellers_dataset
ADD PRIMARY KEY (seller_id);

ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_items_sellers
FOREIGN KEY (seller_id)
REFERENCES olist_sellers_dataset(seller_id);



ALTER TABLE olist_products_dataset
ADD PRIMARY KEY (product_id);


ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_items_products
FOREIGN KEY (product_id)
REFERENCES olist_products_dataset(product_id);



SELECT
    geolocation_zip_code_prefix,
    COUNT(*) AS total_records
FROM olist_geolocation_dataset
GROUP BY geolocation_zip_code_prefix
HAVING COUNT(*) > 1
ORDER BY total_records DESC
LIMIT 10;

SELECT COUNT(*) AS total_zip_codes
FROM zip_code_lookup;
 
DESCRIBE zip_code_lookup;


DESCRIBE olist_customers_dataset;

DESCRIBE olist_geolocation_dataset;

ALTER TABLE olist_customers_dataset
ADD CONSTRAINT fk_customers_zip
FOREIGN KEY (customer_zip_code_prefix)
REFERENCES zip_code_lookup(zip_code_prefix);

ALTER TABLE olist_geolocation_dataset
ADD CONSTRAINT fk_geolocation_zip
FOREIGN KEY (geolocation_zip_code_prefix)
REFERENCES zip_code_lookup(zip_code_prefix);

DESCRIBE olist_products_dataset;
DESCRIBE olist_order_items_dataset;

ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_order_items_product
FOREIGN KEY (product_id)
REFERENCES olist_products_dataset(product_id);





ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_order_items_product
FOREIGN KEY (product_id)
REFERENCES olist_products_dataset(product_id);


ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_order_items_product
FOREIGN KEY (product_id)
REFERENCES olist_products_dataset (product_id);




# KPI 1 : Weekday Vs Weekend (order_purchase_timestamp) Payment Statistics

--  Compare payment statistics for orders placed on weekdays and weekends using the order purchase date.

 -- Tables used
 
 select * from olist_orders_dataset;
 select * from olist_order_payments_dataset;
 
select 
 case when dayofweek(str_to_date(o.order_purchase_timestamp,'%Y-%m-%d'))
 in (1,7) then 'WEEKEND' else 'WEEKDAY'end as DataType,
 count(distinct o.order_id) as Total_Orders,
 count(p.order_id) as Payment_records,
 round(sum(p.payment_value)) as Total_Payments,
 round(avg(p.payment_value),2) as Average_Payment
from
  olist_orders_dataset as o
join
  olist_order_payments_dataset p on o.order_id = p.order_id
group by
  DataType;
 
 # KPI 2:Number of Orders with review score 5 and payment type as credit card.
  
  -- Count the unique orders that received a 5-star review and used a credit card as the payment method.
  
   -- Tables used
   
  select * from olist_order_reviews_dataset;
  select * from olist_order_payments_dataset;
  
  select
  count(distinct p.order_id) as Number_Of_Orders
from
  olist_order_payments_dataset p
join
  olist_order_reviews_dataset r on p.order_id = r.order_id
where 
  r.review_score = 5
  and p.payment_type = 'credit_card';
  

# KPI 3:Average number of days taken for order_delivered_customer_date for pet_shop

-- Calculate the average delivery time, in days, for orders containing products from the pet_shop category.

-- Tables used

select * from olist_order_items_dataset;
select * from product_category_name_translation;
select * from olist_orders_dataset;

ALTER TABLE product_category_name_translation
RENAME COLUMN `ï»¿product_category_name` TO product_category_name;

select 
  product_category_name, 
  COUNT(DISTINCT o.order_id) AS TotalOrders,
  round(avg(datediff(order_delivered_customer_date, order_purchase_timestamp))) as avg_delivery_time
from
  olist_orders_dataset o
join
  olist_order_items_dataset i on i.order_id = o.order_id
join 
  olist_products_dataset p on p.product_id = i.product_id
where
  p.product_category_name = 'pet_shop'
  and o.order_delivered_customer_date is not null and o.order_purchase_timestamp is not null;
  
  #KPI 4:Average price and payment values from customers of sao paulo city
  
  -- Calculate the average product price and average payment value for orders placed by customers from Sao Paulo city.
  
  -- Tables used
  
select * from olist_customers_dataset;
select * from olist_order_items_dataset;
select * from olist_orders_dataset;
select * from olist_order_payments_dataset;

select 
   round(avg(i.price),2) as average_price,
   round(avg(p.payment_value),2) as average_payment
from
   olist_customers_dataset c
join
   olist_orders_dataset o on c.customer_id = o.customer_id
join
   olist_order_items_dataset i on o.order_id = i.order_id
join
   olist_order_payments_dataset p on o.order_id = p.order_id
where
   c.customer_city = "Sao Paulo";
   
  # KPI 5:Relationship between shipping days (order_delivered_customer_date - order_purchase_timestamp) Vs review scores.

-- Analyze the relationship between average shipping days and customer review scores.

-- Tables used
select * from olist_orders_dataset;
select * from olist_order_reviews_dataset;

select 
   round(avg(datediff(order_delivered_customer_date,order_purchase_timestamp)),0) as AvgShippingDays,
   Review_score 
from
   olist_orders_dataset o
join
   olist_order_reviews_dataset r on o.order_id = r.order_id
where
   order_delivered_customer_date is not null
   and order_purchase_timestamp is not null
group by
   review_score 
order by 
   review_score desc;






