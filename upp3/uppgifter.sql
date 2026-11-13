-- Lagrade procedurer
-- 3.1
CREATE OR REPLACE PROCEDURE increase_price () LANGUAGE plpgsql AS $$
BEGIN
    UPDATE products
    SET
        unit_price = unit_price * 1.05;
END;
$$;

-- before
SELECT
	product_id,
	product_name,
	unit_price
FROM
	products;

CALL increase_price ();

-- after
SELECT
	product_id,
	product_name,
	unit_price
FROM
	products;

-- 3.2
CREATE OR REPLACE PROCEDURE increase_selected_category (id int) LANGUAGE plpgsql AS $$
BEGIN
    UPDATE products
    SET
        unit_price = unit_price * 1.05
    WHERE
        category_id = id;
END;
$$;

-- before
SELECT
	category_id,
	product_name,
	unit_price
FROM
	products
ORDER BY
	category_id ASC;

CALL increase_selected_category (2);

-- after
SELECT
	category_id,
	product_name,
	unit_price
FROM
	products
ORDER BY
	category_id ASC;

-- Vyer
-- 3.3
CREATE OR REPLACE VIEW v_product_overview AS
SELECT
	p.product_name,
	c.category_name,
	p.unit_price
FROM
	products AS p
	JOIN categories AS c ON p.category_id = c.category_id;

SELECT
	*
FROM
	v_product_overview;

-- 3.4
CREATE OR REPLACE VIEW v_product_overview_in_sek AS
SELECT
	p.product_name,
	c.category_name,
	p.unit_price,
	ROUND((p.unit_price * 10)::numeric, 2) AS price_sek -- cast real to numeric since northwind declares unit_price as real
FROM
	products AS p
	JOIN categories AS c ON p.category_id = c.category_id;

SELECT
	*
FROM
	v_product_overview_in_sek;

-- Transaktioner
-- 3.5 part 1
BEGIN;

-- before
SELECT
	product_id,
	unit_price
FROM
	products
WHERE
	product_id IN (1, 2);

UPDATE products
SET
	unit_price = unit_price + 100
WHERE
	product_id IN (1, 2);

-- during
SELECT
	product_id,
	unit_price
FROM
	products
WHERE
	product_id IN (1, 2);

ROLLBACK;

-- after
SELECT
	product_id,
	unit_price
FROM
	products
WHERE
	product_id IN (1, 2);

-- 3.5 part 2
BEGIN;

UPDATE products
SET
	unit_price = unit_price + 100
WHERE
	product_id = 1;

UPDATE products
SET
	wrong_column_name = 0 -- column does not exist, so this fails
WHERE
	product_id = 2;

-- fails
SELECT
	unit_price
FROM
	products
WHERE
	product_id = 1;

ROLLBACK;

-- after
SELECT
	unit_price
FROM
	products
WHERE
	product_id = 1;