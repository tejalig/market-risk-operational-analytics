# Data Overview

This project uses the Olist Brazilian E-commerce dataset, a publicly available dataset representing a multi-seller online marketplace.

Due to size and repository cleanliness considerations, raw data files are not stored directly in this repository.
Instead, this project focuses on analytical logic, metric definitions, and decision-making workflows.

## Source
The dataset is publicly available on Kaggle and includes relational tables covering:
- Orders
- Order items
- Sellers
- Reviews
- Payments
- Delivery timestamps

## Tables Used

### orders
- order_id
- order_purchase_timestamp
- order_delivered_customer_date
- order_estimated_delivery_date
- order_status

### order_items
- order_id
- seller_id
- price

### order_reviews
- order_id
- review_score
- review_creation_date

### sellers
- seller_id
- seller_state

## Analytical Grain
Unless otherwise stated, metrics are computed at a seller-month level.
