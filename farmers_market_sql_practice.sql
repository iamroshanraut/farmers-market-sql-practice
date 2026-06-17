/* ============================================================
   FARMERS MARKET SQL PRACTICE
   Core fundamentals: SELECT, WHERE, ORDER BY, LIMIT, AND, OR,
   Derived Columns, CASE, LIKE, IN, CONCAT, ROUND, DISTINCT
   ============================================================ */


-- 1. Vendor Type Lookup
-- Context: The market manager wants a list of all dairy vendors to plan refrigeration logistics for next week.
-- Concepts: SELECT, FROM, WHERE
select * from vendor
where vendor_type = 'Dairy';


-- 2. Alphabetical Product Catalog
-- Context: The marketing team wants a printable product catalog sorted alphabetically for the next newsletter.
-- Concepts: SELECT, ORDER BY
select product_name, product_size from product
order by product_name;


-- 3. Top 5 Most Expensive Inventory Items
-- Context: A new vendor wants to know the highest-priced items currently on record to benchmark their own pricing strategy.
-- Concepts: SELECT, ORDER BY, LIMIT
select product_id, vendor_id, original_price from vendor_inventory
order by original_price desc
limit 5;


-- 4. Customers from a Specific Zip Code
-- Context: The market is planning a local flyer drop and wants to identify customers living in zip code 110002.
-- Concepts: SELECT, WHERE
select customer_first_name, customer_last_name, customer_zip from customer
where customer_zip = '110002';


-- 5. Affordable Produce Booths
-- Context: A budget-conscious new vendor wants an Economy-priced booth designated for Produce.
-- Concepts: SELECT, WHERE, AND
select * from booth
where booth_price_level = 'Economy' and booth_type = 'Produce';


-- 6. Flexible Booth Search
-- Context: The same vendor is now open to either a Produce booth OR any Economy-priced booth.
-- Concepts: SELECT, WHERE, OR
select * from booth
where booth_price_level = 'Economy' or booth_type = 'Produce';


-- 7. Searching Customers by Name Pattern
-- Context: Customer support received a complaint from someone whose first name starts with "Jo".
-- Concepts: SELECT, WHERE, LIKE
select customer_first_name, customer_last_name from customer
where customer_first_name like 'Jo%';


-- 8. Filtering Multiple Vendor Types
-- Context: The market wants a report covering three vendor categories for a "Local Goods" feature.
-- Concepts: SELECT, WHERE, IN
select vendor_name, vendor_type from vendor
where vendor_type in ('Bakery', 'Dairy', 'Farmer');


-- 9. Unique Market Seasons
-- Context: Operations wants to confirm how many distinct seasons have been recorded across all market dates.
-- Concepts: SELECT, DISTINCT
select distinct market_season from market_date_info;


-- 10. Unique Product Categories in Use
-- Context: A vendor wants to know how many different product categories already exist.
-- Concepts: SELECT, DISTINCT
select distinct product_category_id from product;


-- 11. Calculating Transaction Value
-- Context: Finance wants to see the total value of each individual customer purchase transaction.
-- Concepts: SELECT, Derived Columns
select customer_id, product_id, (cost_to_customer_per_qty * quantity) as total_value
from customer_purchases;


-- 12. Rounded Transaction Value
-- Context: Finance wants cleaner numbers for the weekly report.
-- Concepts: SELECT, Derived Columns, ROUND
select customer_id, product_id, round((cost_to_customer_per_qty * quantity), 2) as total_value
from customer_purchases;


-- 13. Full Customer Names for Mailing Labels
-- Context: Marketing needs full names combined into a single field for printing mailing labels.
-- Concepts: SELECT, CONCAT
select concat(customer_first_name, ' ', customer_last_name) as full_name
from customer;


-- 14. Vendor Full Names for Farmer Signage
-- Context: The events team wants a combined owner name for all "Farmer" type vendors for entrance signage.
-- Concepts: SELECT, WHERE, CONCAT
select concat(vendor_owner_first_name, ' ', vendor_owner_last_name) as vendor_full_name
from vendor
where vendor_type = 'Farmer';


-- 15. Categorizing Booth Price Tiers
-- Context: Management wants booths grouped into friendlier labels for an internal dashboard.
-- Concepts: SELECT, CASE
select booth_number,
    case
        when booth_price_level = 'Economy' then 'Budget Booth'
        when booth_price_level = 'Standard' then 'Mid-Tier Booth'
        else 'High-End Booth'
    end as categorized_booth
from booth;


-- 16. High-Value Transaction Flag
-- Context: Finance wants to flag purchases as "High Value" (over ₹100) vs "Regular".
-- Concepts: SELECT, Derived Columns, CASE
select customer_id, product_id,
    round((cost_to_customer_per_qty * quantity), 2) as transaction_value,
    case
        when (cost_to_customer_per_qty * quantity) > 100 then 'High Value'
        else 'Regular'
    end as transaction_flag
from customer_purchases;


-- 17. Filtering Market Days with Bad Winter Weather
-- Context: Operations wants to study how rain or snow affected market days during Winter.
-- Concepts: SELECT, WHERE, AND, OR
select market_date, market_day, market_rain_flag, market_snow_flag
from market_date_info
where market_season = 'Winter' and (market_rain_flag = 1 or market_snow_flag = 1);


-- 18. Searching for High-Traffic Booth Locations
-- Context: A new vendor wants booths near the entrance or near the food court for foot traffic.
-- Concepts: SELECT, WHERE, LIKE, OR
select booth_number, booth_description
from booth
where booth_description like '%Entrance%' or booth_description like '%Food Court%';


-- 19. Top Inventory Items with Stock Tier Tagging
-- Context: Inventory wants to flag the most valuable stocked items as "Premium Stock" or "Standard Stock".
-- Concepts: SELECT, Derived Columns, CASE, ROUND, ORDER BY, LIMIT
select product_id, vendor_id,
    round(original_price, 2) as price,
    case
        when original_price > 15 then 'Premium Stock'
        else 'Standard Stock'
    end as stock_tier
from vendor_inventory
order by original_price desc
limit 10;


-- 20. Comprehensive Customer Spending Report
-- Status: In progress - combines WHERE, AND, IN, Derived Columns, CASE, ROUND, ORDER BY, LIMIT
-- Coming soon
