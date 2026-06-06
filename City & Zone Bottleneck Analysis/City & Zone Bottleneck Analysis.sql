-- City Bottleneck Analysis
SELECT
    city,
    COUNT(*) AS total_orders,
    ROUND(AVG(delay_days),2) AS avg_delay

FROM shipment_delivery_data
WHERE city IS NOT NULL
AND city <> ''
GROUP BY city
ORDER BY avg_delay DESC;

-- City Critical Delay Analysis
SELECT
    city,
    COUNT(*) AS critical_delay_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM shipment_delivery_data
            WHERE delivery_status = 'Critical Delay'
        ),
        2
    ) AS critical_delay_percentage
FROM shipment_delivery_data
WHERE delivery_status = 'Critical Delay'
AND city IS NOT NULL
AND city <> ''
GROUP BY city
ORDER BY critical_delay_orders DESC;

-- Zone Performance Analysis
SELECT
    zone,
    COUNT(*) AS total_orders,
    ROUND(AVG(delay_days),2) AS avg_delay
FROM shipment_delivery_data
WHERE zone IS NOT NULL
AND zone <> ''
GROUP BY zone
ORDER BY avg_delay DESC;