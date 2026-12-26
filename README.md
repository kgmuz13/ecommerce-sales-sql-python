# E-Commerce Sales Analysis — SQL, Python, Excel & Power BI

Business Analyst portfolio project on marketplace orders: revenue, order status, delivery performance, payment methods and customer reviews.

## Business problem
Marketplace growth depends on reliable delivery and good reviews, not just order volume. This project connects orders, payments, items and reviews to find where revenue and customer experience are won or lost.

## Data source (real Kaggle dataset)
- Brazilian E-Commerce Public Dataset by Olist — Kaggle: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
- Download the CSVs into a local `data/` folder (orders, order_items, order_payments, order_reviews, products, customers). Raw data is not redistributed here; follow the dataset licence on Kaggle.

## Tools
- **SQL** — joins across orders/items/payments/reviews and KPI queries (`sql/ecommerce_queries.sql`)
- **Python (pandas)** — merging tables and EDA (`python/ecommerce_analysis.py`)
- **Excel** — PivotTable summaries of monthly revenue, payment type and order status
- **Power BI** — dashboard with DAX measures (below), slicers for month, state and payment type

## KPIs
- Total revenue, number of orders, average order value
- Revenue and orders by month and customer state
- Order status mix (delivered, cancelled, shipped, etc.)
- Average review score and share of low reviews (1-2 stars)
- Payment type mix and average instalments

## Power BI DAX
```DAX
Total Revenue = SUM(order_payments[payment_value])
Total Orders = DISTINCTCOUNT(orders[order_id])
Avg Order Value = DIVIDE([Total Revenue], [Total Orders])
Avg Review Score = AVERAGE(order_reviews[review_score])
```

## Recommendations framework
- Investigate states/categories with low review scores and late deliveries.
- Promote payment options linked to higher order values.
- Track cancelled/unavailable orders as an operations KPI.

## Repository structure
- `sql/ecommerce_queries.sql` — SQL KPI queries with joins
- `python/ecommerce_analysis.py` — pandas EDA script
