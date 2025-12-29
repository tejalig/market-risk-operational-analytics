
## Problem Statement

Marketplace leadership suspects an increase in seller quality issues that may be negatively impacting customer trust and revenue.
However, existing reporting is fragmented across operations, reviews, and logistics, making it difficult to answer the following questions:

- Where does customer risk originate?
- Which sellers contribute disproportionately to negative outcomes?
- Are issues driven by seller behavior, logistics performance, or policy gaps?
- Where should the marketplace intervene first to maximize impact?

The objective of this project is to design an end-to-end analytics solution that defines seller-level risk metrics, quantifies revenue at risk, and translates analytical findings into clear, decision-ready recommendations for leadership.


## Success Criteria

This analysis is considered successful if it:

- Produces a clear, explainable definition of seller risk grounded in measurable operational signals
- Identifies a small subset of sellers or operational factors that disproportionately drive customer complaints and revenue risk
- Quantifies trade-offs between enforcement actions and potential revenue impact
- Results in actionable recommendations that leadership could realistically implement

## Scope & Non-Goals

Out of scope for this project:
- Predictive machine learning models
- Real-time systems or production deployment
- Multiple dashboards or visualization-heavy exploration

The focus is on analytical reasoning, metric design, and decision-making rather than tooling or infrastructure.

## Dataset Overview

This project uses the Olist Brazilian E-commerce dataset, which represents a multi-seller online marketplace.
The dataset contains transactional, seller, customer, review, and logistics information, enabling seller-level operational and risk analysis.

Key tables used:
- Orders: order lifecycle timestamps and status
- Order Items: item-level pricing and seller attribution
- Sellers: seller identifiers and geographic attributes
- Reviews: customer satisfaction and complaint signals
- Payments: order value and payment methods


## Core Business Entities

The analysis is structured around the following core entities:

- Seller: The primary unit of risk and accountability
- Order: A single customer transaction
- Customer Review: Proxy for customer satisfaction and trust
- Logistics Event: Delivery performance and fulfillment quality

Seller-level aggregation is used throughout the analysis to align metrics with operational decision-making.


## Analytical Grain

Unless otherwise stated, all metrics and analyses are computed at the seller-month level.
This allows the analysis to capture trends over time while maintaining sufficient data volume for stable comparisons.

Event-level data is aggregated carefully to avoid double-counting revenue or inflating risk metrics.

## Seller Risk Framework

Seller risk is defined as the likelihood that a seller negatively impacts customer trust or marketplace health through poor fulfillment performance or customer dissatisfaction.

Rather than relying on a single signal, seller risk is modeled as a composite of multiple operational indicators that reflect different failure modes.


### Risk Components

The seller risk score is composed of the following components:

- **Late Delivery Rate**
  - Percentage of orders delivered after the estimated delivery date
  - Proxy for fulfillment reliability and logistics issues

- **Negative Review Rate**
  - Percentage of reviews with low ratings (e.g., 1–2 stars)
  - Proxy for customer dissatisfaction and trust erosion

- **Order Volume**
  - Total number of orders fulfilled by the seller
  - Used as a weighting factor to account for impact scale

These components are intentionally chosen for interpretability, operational relevance, and availability in standard marketplace data.


### Composite Seller Risk Score

A composite seller risk score is constructed by combining normalized risk components:

- Late Delivery Rate
- Negative Review Rate

The score is weighted by order volume to prioritize sellers whose issues have the highest customer and revenue impact.

The objective of the composite score is not to produce a perfect ranking, but to provide a consistent and explainable basis for prioritizing operational intervention.


### Interpretation & Limitations

The seller risk score is not intended to be a predictive model or a punitive enforcement mechanism.
Instead, it serves as a diagnostic tool to:

- Identify concentration of operational risk
- Support prioritization of seller reviews or audits
- Inform policy, logistics, or seller enablement initiatives

The score is designed to be directionally correct, interpretable, and actionable rather than mathematically optimal.


## Metric Computation (SQL)

Seller risk metrics are computed using SQL at a seller-month grain.
Separate queries are used to compute operational performance (late delivery rate) and customer dissatisfaction signals (negative review rate), which are then combined into a composite seller risk score.

All metrics are explicitly defined and computed using aggregations and joins that mirror production-grade analytics workflows.





