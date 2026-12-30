import pandas as pd

df = pd.read_csv("data/raw/order_history_kaggle_data.csv")
rows = len(df)

# only the columns needed for the dashboard
df = df.rename(columns={
    "Order ID": "order_id",
    "Customer ID": "customer_id",
    "Restaurant ID": "restaurant_id",
    "Restaurant name": "restaurant_name",
    "Subzone": "area",
    "Order Placed At": "order_time",
    "Order Status": "order_status",
    "Distance": "distance_km",
    "Items in order": "items",
    "Bill subtotal": "subtotal",
    "Packaging charges": "packaging",
    "Restaurant discount (Promo)": "promo_discount",
    "Restaurant discount (Flat offs, Freebies & others)": "flat_discount",
    "Gold discount": "gold_discount",
    "Brand pack discount": "brand_discount",
    "Total": "order_value",
    "Rating": "rating",
    "KPT duration (minutes)": "prep_minutes",
    "Rider wait time (minutes)": "rider_wait_minutes",
})
df = df[[
    "order_id", "customer_id", "restaurant_id", "restaurant_name", "area",
    "order_time", "order_status", "distance_km", "items", "subtotal",
    "packaging", "promo_discount", "flat_discount", "gold_discount",
    "brand_discount", "order_value", "rating", "prep_minutes",
    "rider_wait_minutes",
]]

for col in ["restaurant_name", "area", "order_status", "distance_km"]:
    df[col] = df[col].str.strip()

# dates look like "11:38 PM, September 10 2024"
df["order_time"] = pd.to_datetime(df["order_time"], format="%I:%M %p, %B %d %Y")
df["order_date"] = df["order_time"].dt.date
df["order_month"] = df["order_time"].dt.strftime("%Y-%m")
df["order_weekday"] = df["order_time"].dt.day_name()
df["order_hour"] = df["order_time"].dt.hour

# "3km" -> 3, taking "<1km" as 0.5
df["distance_km"] = df["distance_km"].replace("<1km", "0.5km")
df["distance_km"] = df["distance_km"].str.replace("km", "").astype(float)

# "1 x Fries, 2 x Pizza" -> 3
quantities = df["items"].str.findall(r"(?:^|, )(\d+) x ")
df["item_count"] = quantities.apply(lambda q: sum(int(n) for n in q))
df = df.drop(columns="items")

df["total_discount"] = (
    df["promo_discount"] + df["flat_discount"]
    + df["gold_discount"] + df["brand_discount"]
).round(2)
df["is_delivered"] = (df["order_status"] == "Delivered").astype(int)

# make sure nothing broke
expected = df["subtotal"] + df["packaging"] - df["total_discount"]
assert len(df) == rows
assert df["order_id"].is_unique
assert (df["item_count"] > 0).all()
assert ((expected - df["order_value"]).abs() < 0.05).all()

# ratings are missing for most orders, leaving them blank
print(df.isna().sum())

df.to_csv("data/clean/orders_clean.csv", index=False)
print(len(df), "orders saved,", df["is_delivered"].sum(), "delivered")
