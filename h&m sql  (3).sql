

-- CUSTOMER TABLE

CREATE TABLE customers (
    customer_id TEXT PRIMARY KEY,
    age INTEGER,
    postal_code TEXT,
    club_member_status TEXT,
    fashion_news_frequency TEXT,
    FN INTEGER,
    Active INTEGER
);

-- PRODUCT TABLE

CREATE TABLE products (
    article_id INTEGER PRIMARY KEY,
    product_code INTEGER,
    product_name TEXT,
    product_type_no INTEGER,
    product_type_name TEXT,
    product_group_name TEXT,
    colour_group_name TEXT,
    department_name TEXT,
    index_name TEXT,
    index_group_name TEXT,
    section_name TEXT,
    garment_group_name TEXT,
    detail_desc TEXT
);

-- SALES TABLE

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
    t_dat TEXT,
    customer_id TEXT,
    article_id INTEGER,
    price REAL,
    sales_channel_id INTEGER,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (article_id)
        REFERENCES products(article_id)
);


-- =========================================
-- INSERT CUSTOMERS
-- =========================================

INSERT OR IGNORE INTO customers
SELECT DISTINCT
    customer_id,
    age,
    postal_code,
    club_member_status,
    fashion_news_frequency,
    FN,
    Active
FROM hm_sales_raw
WHERE customer_id IS NOT NULL;


-- =========================================
-- INSERT PRODUCTS
-- =========================================

INSERT OR IGNORE INTO products (
    article_id,
    product_code,
    product_name,
    product_type_no,
    product_type_name,
    product_group_name,
    colour_group_name,
    department_name,
    index_name,
    index_group_name,
    section_name,
    garment_group_name,
    detail_desc
)
SELECT DISTINCT
    article_id,
    product_code,
    prod_name,
    product_type_no,
    product_type_name,
    product_group_name,
    colour_group_name,
    department_name,
    index_name,
    index_group_name,
    section_name,
    garment_group_name,
    detail_desc
FROM hm_sales_raw
WHERE article_id IS NOT NULL;


-- =========================================
-- INSERT CUSTOMERS
-- =========================================

INSERT OR IGNORE INTO customers
SELECT DISTINCT
    customer_id,
    age,
    postal_code,
    club_member_status,
    fashion_news_frequency,
    FN,
    Active
FROM hm_sales_raw
WHERE customer_id IS NOT NULL;


-- =========================================
-- INSERT PRODUCTS
-- =========================================

INSERT OR IGNORE INTO products (
    article_id,
    product_code,
    product_name,
    product_type_no,
    product_type_name,
    product_group_name,
    colour_group_name,
    department_name,
    index_name,
    index_group_name,
    section_name,
    garment_group_name,
    detail_desc
)
SELECT DISTINCT
    article_id,
    product_code,
    prod_name,
    product_type_no,
    product_type_name,
    product_group_name,
    colour_group_name,
    department_name,
    index_name,
    index_group_name,
    section_name,
    garment_group_name,
    detail_desc
FROM hm_sales_raw
WHERE article_id IS NOT NULL;


-- =========================================
-- INSERT SALES
-- =========================================

INSERT INTO sales (
    t_dat,
    customer_id,
    article_id,
    price,
    sales_channel_id
)
SELECT
    t_dat,
    customer_id,
    article_id,
    price,
    sales_channel_id
FROM hm_sales_raw
WHERE customer_id IS NOT NULL
AND article_id IS NOT NULL;


-- CHECKING THE TABLE COLUMNS

PRAGMA table_info(customers);

PRAGMA table_info(products);

PRAGMA table_info(sales);


-- CHECK TOTAL CUSTOMERS

SELECT COUNT(*) AS customers_loaded
FROM customers;

-- CHECK TOTAL PRODUCTS

SELECT COUNT(*) AS products_loaded
FROM products;

-- CHECK TOTAL SALES

SELECT COUNT(*) AS sales_loaded
FROM sales;


-- 1. SALES TEAM WANTS TO SEE ALL CUSTOMERS

SELECT * FROM customers;


-- 2. MARKETING TEAM NEEDS PRODUCT NAME,
-- DEPARTMENT AND PRICE

SELECT
    p.product_name,
    p.department_name,
    s.price
FROM products p
JOIN sales s
ON p.article_id = s.article_id;


-- 3. WHICH PRODUCT GROUPS DOES H&M SELL?

SELECT DISTINCT product_group_name
FROM products;


-- 4. WHICH DEPARTMENT AND PRODUCT GROUP
-- COMBINATIONS EXIST?

SELECT DISTINCT
    department_name,
    product_group_name
FROM products;


-- 5. USING ALIASES
-- CHANGE COLUMN NAMES TO PRODUCT NAME AND PRICE




SELECT
    p.product_name,
    s.price
FROM products p
JOIN sales s
ON p.article_id = s.article_id
WHERE s.price BETWEEN 0.01 AND 0.05;


-- 2. SHOW PRODUCTS IN NIGHTWEAR,
-- GARMENT UPPER BODY AND UNDERWEAR GROUPS

SELECT
    product_name,
    product_group_name
FROM products
WHERE product_group_name IN (
    'Nightwear',
    'Garment Upper body',
    'Underwear'
);


-- 3. SHOW CUSTOMERS WHOSE MEMBERSHIP
-- STATUS IS NOT ACTIVE OR PRE-CREATE

SELECT
    customer_id,
    club_member_status
FROM customers
WHERE club_member_status NOT IN (
    'ACTIVE',
    'PRE-CREATE'
);

-- QUERY 1: FILTER USING AND AND OR

SELECT
    sale_id,
    customer_id,
    article_id,
    price,
    sales_channel_id
FROM sales
WHERE price > 0.02
AND (sales_channel_id = 1 OR sales_channel_id = 2)
ORDER BY price DESC
LIMIT 20;

-- QUERY 2: SEARCH USING LIKE

SELECT
    article_id,
    product_name,
    department_name
FROM products
WHERE product_name LIKE '%dress%'
LIMIT 50;

-- QUERY 3: CHECK MISSING VALUES

SELECT
    customer_id,
    club_member_status,
    fashion_news_frequency
FROM customers
WHERE club_member_status IS NULL
   OR fashion_news_frequency IS NULL;
   
   -- QUERY 4: HANDLE NULL VALUES

SELECT
    customer_id,
    COALESCE(club_member_status, 'Unknown')
        AS membership_status,
    COALESCE(fashion_news_frequency, 'Not Available')
        AS news_frequency
FROM customers
LIMIT 50;

-- QUERY 5: ROUND AND AVG FUNCTIONS

SELECT
    p.product_group_name,
    ROUND(AVG(s.price), 4) AS average_price
FROM products p
INNER JOIN sales s
ON p.article_id = s.article_id
GROUP BY p.product_group_name
ORDER BY average_price DESC;

-- QUERY 6: GROUP BY AND SUM

SELECT
    p.product_group_name,
    COUNT(s.sale_id) AS total_transactions,
    ROUND(SUM(s.price), 4) AS total_revenue,
    ROUND(AVG(s.price), 4) AS average_price
FROM products p
INNER JOIN sales s
ON p.article_id = s.article_id
GROUP BY p.product_group_name
ORDER BY total_revenue DESC;

-- QUERY 7: GROUP BY AND HAVING

SELECT
    p.product_group_name,
    COUNT(s.sale_id) AS total_transactions
FROM products p
INNER JOIN sales s
ON p.article_id = s.article_id
GROUP BY p.product_group_name
HAVING COUNT(s.sale_id) > 100
ORDER BY total_transactions DESC;

-- QUERY 8: CASE WHEN FUNCTION

SELECT
    sale_id,
    price,
    CASE
        WHEN price < 0.02 THEN 'Low Price'
        WHEN price BETWEEN 0.02 AND 0.05 THEN 'Medium Price'
        ELSE 'High Price'
    END AS price_category
FROM sales
LIMIT 100;

-- QUERY 9: INNER JOIN CUSTOMERS AND SALES

SELECT
    c.customer_id,
    c.age,
    c.club_member_status,
    s.sale_id,
    s.price,
    s.t_dat
FROM customers c
INNER JOIN sales s
ON c.customer_id = s.customer_id
LIMIT 100;

-- QUERY 10: LEFT JOIN

SELECT
    c.customer_id,
    c.age,
    c.club_member_status
FROM customers c
LEFT JOIN sales s
ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL;

-- QUERY 11: LEFT JOIN PRODUCTS AND SALES

SELECT
    p.article_id,
    p.product_name,
    p.product_group_name
FROM products p
LEFT JOIN sales s
ON p.article_id = s.article_id
WHERE s.sale_id IS NULL;

-- QUERY 12: MONTHLY SALES ANALYSIS

SELECT
    strftime('%Y', t_dat) AS sales_year,
    strftime('%m', t_dat) AS sales_month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(price), 4) AS total_sales_value
FROM sales
GROUP BY
    strftime('%Y', t_dat),
    strftime('%m', t_dat)
ORDER BY sales_year, sales_month;


-- QUERY 13: COMPLETE AGGREGATE ANALYSIS

SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(price), 4) AS total_price,
    ROUND(AVG(price), 4) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM sales;
