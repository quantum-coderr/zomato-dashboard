# Restaurant Sales Analysis: Zomato Orders

I looked at five months of Zomato orders (Sep 2024 to Jan 2025) from 6 restaurant brands in Delhi NCR. I wanted to know where the sales come from, and whether customers come back.

**Tools:** Python (pandas), MySQL, Tableau

**Live dashboard:** [View on Tableau Public](https://public.tableau.com/app/profile/rohan.singh5868/viz/RestaurantSalesDashboard-ZomatoOrders/SalesDashboard)

![Sales dashboard](images/dashboard.png)

## What I found

**1. Repeat customers matter most.** 33% of customers ordered more than once, and they placed 64% of the orders.
*Next step:* give half of new customers an offer on their second order, then compare how many in each half return within 60 days.

**2. A first-order discount didn't mean more repeat orders at Aura Pizzas.** 31.5% came back within 60 days, with or without one. At Swaad it was 38% with a discount and 30% without, but part of that gap comes from which month people first ordered.
*Next step:* test a smaller first-order discount against the usual one before changing anything.

**3. January sales fell 9%.** Vasant Kunj, DLF Phase 1 and Shahdara fell the most. In Vasant Kunj and Shahdara, orders stopped completely in early January, and the data doesn't say why.
*Next step:* set an alert for when an area suddenly stops getting orders.

## Files

- `scripts/` cleans the raw file and loads it into MySQL
- `sql/` has one query file per question
- `dashboard/` has the Tableau workbook

## Run it yourself

Download the CSV from [Kaggle](https://www.kaggle.com/datasets/sujalsuthar/food-delivery-order-history-data) and save it as `data/raw/order_history_kaggle_data.csv`. Then:

```bash
mkdir -p data/clean
python3 scripts/clean_orders.py
mysql -u root < sql/create_table.sql
python3 scripts/load_orders.py | mysql -u root zomato_analysis
mysql -u root zomato_analysis < sql/monthly_sales.sql
```

## Keep in mind

- This is public Kaggle data with made-up restaurant names. I couldn't confirm where it originally came from.
- Sales only count delivered orders. There's no cost data, so I can't say anything about profit.
- Only about 12% of orders have a rating.
- The discount result is a pattern, not proof. That's why I suggest testing it.
