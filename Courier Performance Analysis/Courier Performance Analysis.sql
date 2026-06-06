
-- Q1. Average Delay Per Courier

SELECT
    courier,
    ROUND(AVG(delay_days),2) AS avg_delay
FROM shipment_delivery_data
WHERE courier IS NOT NULL
AND courier <> ''
GROUP BY courier
ORDER BY avg_delay DESC;


-- Q2. Courier SLA Performance Analysis

SELECT
    courier,
    delivery_status,
    COUNT(*) AS total_orders
FROM shipment_delivery_data
WHERE courier IS NOT NULL
AND courier <> ''
GROUP BY courier, delivery_status
ORDER BY courier, total_orders DESC;


-- Q3. Courier SLA Percentage Analysis

SELECT
    courier,
    delivery_status,
    COUNT(*) AS total_orders,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER(PARTITION BY courier),
        2
    ) AS percentage_share

FROM shipment_delivery_data

WHERE courier IS NOT NULL
AND courier <> ''

GROUP BY courier, delivery_status

ORDER BY courier, percentage_share DESC;