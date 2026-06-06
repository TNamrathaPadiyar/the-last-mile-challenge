CREATE DATABASE logistics_analytics;
USE logistics_analytics;
CREATE TABLE shipment_delivery_data (

    order_id VARCHAR(20) PRIMARY KEY,

    courier VARCHAR(50),

    order_date DATE,

    promised_date DATE,

    delivered_date DATE,

    delay_days INT,

    city VARCHAR(50),

    zone VARCHAR(20),

    category VARCHAR(50),

    weight_kg DECIMAL(5,2),

    delivery_status VARCHAR(30)

);

SELECT * FROM logistics_analytics.shipment_delivery_data;
SELECT COUNT(*) FROM logistics_analytics.shipment_delivery_data;
SELECT COUNT(DISTINCT order_id)
FROM shipment_delivery_data;