-- Seller-level review metrics
-- Grain: seller_id, month

DROP VIEW IF EXISTS seller_review_metrics;


CREATE VIEW seller_review_metrics AS
WITH reviews_base AS (
    SELECT
        oi.seller_id,
        strftime('%Y-%m-01', r.review_creation_date) AS review_month,
        r.review_score
    FROM order_reviews r
    JOIN orders o
        ON r.order_id = o.order_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
)

SELECT
    seller_id,
    review_month,
    COUNT(*) AS total_reviews,
    SUM(
        CASE
            WHEN review_score <= 2 THEN 1 ELSE 0
        END
    ) AS negative_reviews,
    SUM(
        CASE
            WHEN review_score <= 2 THEN 1 ELSE 0
        END
    ) * 1.0 / NULLIF(COUNT(*), 0) AS negative_review_rate
FROM reviews_base
GROUP BY seller_id, review_month;
