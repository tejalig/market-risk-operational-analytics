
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

Raw data files are not included in this repository; see `data/README.md` for dataset structure and sourcing details.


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

## Key Insights

Analysis of seller-level risk metrics reveals a strong concentration of operational risk within a relatively small subset of sellers.

Key observations include:

- Seller risk is highly skewed, with a minority of sellers accounting for a disproportionate share of late deliveries and negative reviews.
- Late delivery performance is a stronger and more consistent driver of seller risk than negative reviews, indicating that logistics and fulfillment issues are a primary contributor to customer dissatisfaction.
- High-risk sellers tend to combine moderate-to-high order volume with poor operational reliability, amplifying their impact on customer trust and revenue.


### Risk Concentration Analysis

Seller risk follows a Pareto-like distribution:
- Approximately the top 10–15% of sellers contribute to a majority of observed customer risk signals.
- The long tail of sellers exhibits relatively low and stable risk, suggesting that broad enforcement actions would be inefficient.

This concentration suggests that targeted interventions focused on high-risk sellers are likely to deliver significantly higher return on effort compared to platform-wide changes.


## Decision Simulation

To translate metrics into action, the following intervention scenarios were evaluated conceptually:

### Scenario 1: Target Top-Risk Sellers
- Focus enforcement, audits, or enablement on the top 10% of sellers by composite risk score
- Expected outcome: Disproportionate reduction in late deliveries and customer complaints with limited impact on overall marketplace revenue

### Scenario 2: Platform-Wide Policy Tightening
- Apply stricter delivery or review standards uniformly across all sellers
- Expected outcome: Modest risk reduction but higher operational cost and increased friction for low-risk sellers

### Scenario 3: Logistics-Focused Intervention
- Prioritize logistics improvements or carrier changes for sellers with high late delivery rates
- Expected outcome: Direct reduction in the primary driver of seller risk without punitive enforcement actions


## Recommendation

Based on the analysis, the recommended approach is a targeted intervention strategy focused on the highest-risk sellers.

Priority should be given to sellers with:
- Consistently high late delivery rates
- Moderate-to-high order volume
- Repeated negative customer feedback

This approach balances risk reduction with revenue protection and minimizes unnecessary friction for the majority of compliant sellers.


## Conclusion

This project demonstrates an end-to-end analytics workflow, from ambiguous problem framing and metric design to SQL-based analysis and executive decision-making.

The focus is intentionally placed on interpretability, actionability, and business trade-offs rather than tooling or infrastructure, reflecting how analytics is used in real-world marketplace environments.







