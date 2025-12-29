-- Seller-level delivery metrics
-- Grain: seller_id, month
DROP VIEW IF EXISTS seller_delivery_metrics;


CREATE VIEW seller_delivery_metrics AS
WITH orders_base AS (
    SELECT
        o.order_id,
        oi.seller_id,
        strftime('%Y-%m-01', o.order_purchase_timestamp) AS order_month,
        o.order_delivered_customer_date,
        o.order_estimated_delivery_date
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
)

SELECT
    seller_id,
    order_month,
    COUNT(order_id) AS total_orders,
    SUM(
        CASE
            WHEN order_delivered_customer_date > order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) AS late_deliveries,
    SUM(
        CASE
            WHEN order_delivered_customer_date > order_estimated_delivery_date
            THEN 1 ELSE 0
        END
    ) * 1.0 / NULLIF(COUNT(order_id), 0) AS late_delivery_rate
FROM orders_base
GROUP BY seller_id, order_month;
