-- 2.1
SELECT
    first_name,
    last_name
FROM
    employees;

-- 2.2
SELECT
    home_phone
FROM
    employees
WHERE
    title LIKE 'Vice President%';

-- 2.3
SELECT
    contact_name,
    contact_title
FROM
    suppliers
WHERE
    company_name LIKE 'Svensk Sjöföda AB';

-- 2.4
SELECT
    first_name,
    last_name,
    birth_date
FROM
    employees
ORDER BY
    birth_date DESC;

-- 2.5
SELECT
    *
FROM
    customers
ORDER BY
    country,
    city;

-- 2.6
SELECT
    last_name
FROM
    employees
WHERE
    last_name LIKE '%an%';

-- 2.7
SELECT
    *
FROM
    employees
WHERE
    title LIKE '%Vice%'
    OR title LIKE '%President%'
    OR title LIKE '%Manager%';

-- Beräkningar
-- 2.8
SELECT
    product_name,
    unit_price,
    unit_price * 1.07 AS price_after_increase
FROM
    products;

-- 2.9
SELECT
    product_name,
    unit_price * units_in_stock AS stock_value
FROM
    products;

-- 2.10
SELECT
    product_name,
    units_in_stock,
    reorder_level
FROM
    products
WHERE
    units_in_stock < reorder_level;

-- 2.11
SELECT
    product_name,
    units_in_stock,
    units_on_order
FROM
    products
WHERE
    units_in_stock + units_on_order < reorder_level;

-- Kombinera
-- 2.12
SELECT
    products.product_name,
    categories.category_name
FROM
    products
    JOIN categories ON products.category_id = categories.category_id
WHERE
    products.product_name = 'Lakkalikööri';

-- 2.13
SELECT
    suppliers.company_name,
    products.product_name
FROM
    suppliers
    JOIN products ON (products.supplier_id = suppliers.supplier_id)
WHERE
    products.product_name = 'Gravad lax';

-- 2.14
SELECT
    od.order_id,
    p.product_name,
    s.company_name
FROM
    order_details AS od
    JOIN products AS p ON od.product_id = p.product_id
    JOIN suppliers AS s ON p.supplier_id = s.supplier_id
WHERE
    od.order_id = 10249;

-- Sammanställningar och mer avancerade frågor
-- 2.15
SELECT
    COUNT(*)
FROM
    employees
WHERE
    title = 'Sales Representative';

-- 2.16
-- order lines
SELECT
    o.order_date,
    od.order_id,
    od.product_id,
    od.unit_price,
    od.quantity
FROM
    orders AS o
    JOIN order_details AS od ON o.order_id = od.order_id
WHERE
    o.order_date = '1996-12-12';

-- total value
SELECT
    SUM(od.unit_price * od.quantity)
FROM
    orders AS o
    JOIN order_details AS od ON o.order_id = od.order_id
WHERE
    o.order_date = '1996-12-12';

-- 2.17
SELECT
    p.product_name,
    c.category_name,
    od.discount,
    SUM(od.unit_price * od.quantity) AS total_value,
    SUM(od.unit_price * od.quantity * (1 - od.discount)) AS total_value_discounted
FROM
    products AS p
    JOIN categories AS c ON p.category_id = c.category_id
    JOIN order_details AS od ON p.product_id = od.product_id
GROUP BY
    p.product_name,
    c.category_name,
    od.discount;


-- 2.18
SELECT
    c.customer_id,
    c.company_name,
    o.order_id
FROM
    customers AS c -- Left table with all customers
    LEFT JOIN orders AS o ON c.customer_id = o.customer_id -- joins all the orders with customers which gets us the NULL customers together with the rest
WHERE
    o.customer_id IS NULL; -- Only gets us the NULL customers

-- 2.19
-- before
SELECT
    product_name,
    unit_price,
    unit_price * 1.20 AS new_price
FROM
    products
WHERE
    category_id = 4;

-- update
UPDATE products
SET
    unit_price = unit_price * 1.20
WHERE
    category_id = 4;

-- after
SELECT
    p.product_name,
    p.unit_price
FROM
    products AS p
WHERE
    p.category_id = 4;

-- 2.20
-- before
SELECT
    s.company_name,
    p.product_id,
    p.product_name,
    p.unit_price
FROM
    products AS p
    JOIN suppliers AS s ON p.supplier_id = s.supplier_id
ORDER BY
    s.company_name,
    p.product_id;

-- update
UPDATE products
SET
    unit_price = unit_price * 1.1
WHERE
    supplier_id = 4;

-- after: only Tokyo Traders (supplier_id = 4) should have changed, by 10 %
SELECT
    s.company_name,
    p.product_id,
    p.product_name,
    p.unit_price
FROM
    products AS p
    JOIN suppliers AS s ON p.supplier_id = s.supplier_id
ORDER BY
    s.company_name,
    p.product_id;
