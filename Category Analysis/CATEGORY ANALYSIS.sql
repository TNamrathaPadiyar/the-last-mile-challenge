
-- Category Analysis
-- Table: shipment_delivery_data

-- Q1. Average delivery delay by product category
SELECT
    TRIM(category) AS category,
    COUNT(*) AS total_orders,
    ROUND(AVG(delay_days), 2) AS avg_delay
FROM shipment_delivery_data
WHERE category IS NOT NULL
  AND TRIM(category) <> ''
  AND delay_days IS NOT NULL
GROUP BY TRIM(category)
ORDER BY avg_delay DESC;


-- Q2. Critical delivery delays by product category
SELECT
    TRIM(category) AS category,
    COUNT(*) AS critical_delay_orders
FROM shipment_delivery_data
WHERE category IS NOT NULL
  AND TRIM(category) <> ''
  AND delivery_status = 'Critical Delay'
GROUP BY TRIM(category)
ORDER BY critical_delay_orders DESC;


-- Q3. Shipment contribution percentage by product category
SELECT
    TRIM(category) AS category,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS shipment_percentage
FROM shipment_delivery_data
WHERE category IS NOT NULL
  AND TRIM(category) <> ''
GROUP BY TRIM(category)
ORDER BY total_orders DESC;
