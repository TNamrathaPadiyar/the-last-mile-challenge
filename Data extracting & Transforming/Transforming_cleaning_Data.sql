
-- DATA CLEANING

--  Check total records
SELECT COUNT(*) AS total_records
FROM shipment_delivery_data;

--  Check duplicate order IDs
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM shipment_delivery_data
GROUP BY order_id
HAVING COUNT(*) > 1;


-- Check missing courier values
SELECT COUNT(*) AS missing_courier
FROM shipment_delivery_data
WHERE courier IS NULL
OR courier = '';

--  Check missing city values
SELECT COUNT(*) AS missing_city
FROM shipment_delivery_data
WHERE city IS NULL
OR city = '';


-- Check missing zone values
SELECT COUNT(*) AS missing_zone
FROM shipment_delivery_data
WHERE zone IS NULL
OR zone = '';


-- Check missing category values
SELECT COUNT(*) AS missing_category
FROM shipment_delivery_data
WHERE category IS NULL
OR category = '';


--  Check invalid order dates
SELECT COUNT(*) AS invalid_order_dates
FROM shipment_delivery_data
WHERE order_date = '0000-00-00';


-- Check invalid promised dates
SELECT COUNT(*) AS invalid_promised_dates
FROM shipment_delivery_data
WHERE promised_date = '0000-00-00';


-- Check invalid delivered dates
SELECT COUNT(*) AS invalid_delivered_dates
FROM shipment_delivery_data
WHERE delivered_date = '0000-00-00';

SET SQL_SAFE_UPDATES = 0;
--  Convert invalid dates to NULL
UPDATE shipment_delivery_data
SET order_date = NULL
WHERE order_date = '0000-00-00';

UPDATE shipment_delivery_data
SET promised_date = NULL
WHERE promised_date = '0000-00-00';

UPDATE shipment_delivery_data
SET delivered_date = NULL
WHERE delivered_date = '0000-00-00';


-- Convert blank category to NULL

UPDATE shipment_delivery_data
SET category = NULL
WHERE category = '';

SET SQL_SAFE_UPDATES = 1;
-- Data quality audit

SELECT 'courier' AS column_name,
COUNT(*) AS bad_rows
FROM shipment_delivery_data
WHERE courier IS NULL OR courier = ''

UNION ALL

SELECT 'city',
COUNT(*)
FROM shipment_delivery_data
WHERE city IS NULL OR city = ''

UNION ALL

SELECT 'zone',
COUNT(*)
FROM shipment_delivery_data
WHERE zone IS NULL OR zone = ''

UNION ALL

SELECT 'category',
COUNT(*)
FROM shipment_delivery_data
WHERE category IS NULL OR category = '';