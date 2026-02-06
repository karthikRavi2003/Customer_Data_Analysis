USE project_customer_segmentation;
SELECT * FROM customer;

# 1) How is the shopping distribution according to gender ?
SELECT 
    gender,
    COUNT(*) AS total_orders
FROM customer
GROUP BY gender;

# 2) 2.	Which gender did we sell more products to?
SELECT 
    gender,
    SUM(quantity) AS total_products_sold
FROM customer
GROUP BY gender
ORDER BY total_products_sold DESC;

# 3) Which gender generated more revenue?
SELECT 
    gender,
    SUM(price) AS total_revenue
FROM customer
GROUP BY gender
ORDER BY total_revenue DESC;
select * from customer;

# 4) Distribution of purchase categories relative to other columns?
SELECT 
    gender,
    category,
    COUNT(*) AS total_purchases
FROM customer
GROUP BY gender, category
ORDER BY gender, total_purchases DESC;

# 5) How is the shopping distribution according to age?
SELECT 
    age,
    COUNT(*) AS total_orders
FROM customer
GROUP BY age
ORDER BY age;
# 5.1) 
SELECT
    CASE
        WHEN age < 25 THEN 'Youth'
        WHEN age BETWEEN 25 AND 40 THEN 'Adult'
        ELSE 'Senior'
    END AS age_category,
    COUNT(*) AS total_orders
FROM customer
GROUP BY age_category;

# 6) Which age cat did we sell more products to?
SELECT
    CASE
        WHEN age < 25 THEN 'Youth'
        WHEN age BETWEEN 25 AND 40 THEN 'Adult'
        ELSE 'Senior'
    END AS age_category,
    SUM(quantity) AS total_products_sold
FROM customer
GROUP BY age_category
ORDER BY total_products_sold DESC;

# 7) Which age cat generated more revenue?
SELECT
    CASE
        WHEN age < 25 THEN 'Youth'
        WHEN age BETWEEN 25 AND 40 THEN 'Adult'
        ELSE 'Senior'
    END AS age_category,
    SUM(price) AS total_revenue
FROM customer
GROUP BY age_category
ORDER BY total_revenue DESC;

# 8) Distribution of purchase categories relative to other columns?
SELECT
    CASE
        WHEN age < 25 THEN 'Youth'
        WHEN age BETWEEN 25 AND 40 THEN 'Adult'
        ELSE 'Senior'
    END AS age_category,
    category,
    COUNT(*) AS total_purchases
FROM customer
GROUP BY age_category, category
ORDER BY age_category, total_purchases DESC;

# 9) Does the payment method have a relation with other columns?
SELECT
    payment_method,
    gender,
    category,
    COUNT(*) AS total_transactions
FROM customer
GROUP BY payment_method, gender, category
ORDER BY payment_method, total_transactions DESC;

# 10) How is the distribution of the payment method?
SELECT
    payment_method,
    COUNT(*) AS total_transactions
FROM customer
GROUP BY payment_method
ORDER BY total_transactions DESC;
