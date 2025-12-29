-- Composite seller risk score
-- Combines operational and review risk
DROP VIEW IF EXISTS seller_risk_score;

CREATE VIEW seller_risk_score AS
SELECT
    d.seller_id,
    d.order_month,
    d.total_orders,
    d.late_delivery_rate,
    COALESCE(r.negative_review_rate, 0) AS negative_review_rate,
    (0.6 * d.late_delivery_rate + 0.4 * COALESCE(r.negative_review_rate, 0))
        * LOG(1 + d.total_orders) AS seller_risk_score
FROM seller_delivery_metrics d
LEFT JOIN seller_review_metrics r
    ON d.seller_id = r.seller_id
   AND d.order_month = r.review_month;

