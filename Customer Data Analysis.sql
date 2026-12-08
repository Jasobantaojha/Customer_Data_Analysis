show databases;

use project_customer_segmentation;

show tables;

select * from customer limit 10;

SELECT
    gender,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_products
FROM customer
GROUP BY gender;

SELECT
    gender,
    SUM(quantity) AS total_products
FROM customer
GROUP BY gender
ORDER BY total_products DESC;

SELECT
    gender,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY gender
ORDER BY total_revenue DESC;

SELECT
    category,
    SUM(quantity) AS total_products,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY category
ORDER BY total_revenue DESC;

SELECT
    CASE
        WHEN age < 20 THEN 'Under 20'
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        WHEN age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+'
    END AS age_group,

    COUNT(*) AS total_transactions,

    SUM(quantity) AS total_products,

    SUM(quantity * price) AS total_revenue

FROM customer

GROUP BY age_group

ORDER BY MIN(age);

SELECT
    CASE
        WHEN age < 20 THEN 'Under 20'
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        WHEN age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+'
    END AS age_group,

    category,

    SUM(quantity) AS total_products,

    SUM(quantity * price) AS total_revenue

FROM customer

GROUP BY age_group, category

ORDER BY age_group, total_revenue DESC;

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_products,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY payment_method
ORDER BY total_transactions DESC;

SELECT
    payment_method,
    gender,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_products,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY payment_method, gender
ORDER BY payment_method, gender;