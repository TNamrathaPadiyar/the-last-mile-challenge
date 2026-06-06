-- Monthly orders and average delay
SELECT
    MONTH(order_date) AS month_no,
    COUNT(*) AS total_orders,
    ROUND(AVG(delay_days),2) AS avg_delay
FROM shipment_delivery_data
WHERE order_date IS NOT NULL 
GROUP BY MONTH(order_date)
ORDER BY month_no;

-- Monthly critical delays
SELECT
    MONTH(order_date) AS month_no,
    COUNT(*) AS critical_delay_orders
FROM shipment_delivery_data
WHERE delivery_status = 'Critical Delay'
AND order_date IS NOT NULL
GROUP BY MONTH(order_date)
ORDER BY critical_delay_orders DESC;