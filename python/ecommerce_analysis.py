"""E-commerce (Olist) EDA.
Dataset: Kaggle Brazilian E-Commerce by Olist
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
Place the CSVs in data/ and run:
    python python/ecommerce_analysis.py
"""
import pandas as pd


def main():
    orders = pd.read_csv("data/olist_orders_dataset.csv", parse_dates=["order_purchase_timestamp"])
    payments = pd.read_csv("data/olist_order_payments_dataset.csv")
    reviews = pd.read_csv("data/olist_order_reviews_dataset.csv")
    customers = pd.read_csv("data/olist_customers_dataset.csv")
    delivered = orders[orders["order_status"] == "delivered"]
    merged = delivered.merge(payments, on="order_id", how="left")
    print(f"Delivered orders: {delivered['order_id'].nunique()}")
    print(f"Total revenue: {merged['payment_value'].sum():,.2f}")
    print(f"Avg order value: {merged.groupby('order_id')['payment_value'].sum().mean():,.2f}")
    merged = merged.assign(month=merged["order_purchase_timestamp"].dt.to_period("M"))
    print("\nMonthly revenue")
    print(merged.groupby("month")["payment_value"].sum().round(2))
    print("\nOrder status mix")
    print(orders["order_status"].value_counts(normalize=True).mul(100).round(2))
    print("\nPayment type mix")
    print(payments.groupby("payment_type")["payment_value"].agg(["count", "sum"]).round(2))
    print("\nReview scores")
    print(reviews["review_score"].value_counts().sort_index())
    state = delivered.merge(customers, on="customer_id").merge(payments, on="order_id")
    print("\nRevenue by customer state (top 10)")
    print(state.groupby("customer_state")["payment_value"].sum().sort_values(ascending=False).head(10).round(2))


if __name__ == "__main__":
    main()
