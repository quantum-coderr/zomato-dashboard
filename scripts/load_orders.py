# turns the clean csv into INSERT statements for mysql
# usage: python3 scripts/load_orders.py | mysql -u root zomato_analysis
import csv


def sql_value(value):
    if value == "":
        return "NULL"
    return "'" + value.replace("\\", "\\\\").replace("'", "''") + "'"


with open("data/clean/orders_clean.csv", newline="", encoding="utf-8") as f:
    reader = csv.reader(f)
    columns = ", ".join(next(reader))
    rows = ["(" + ", ".join(sql_value(v) for v in row) + ")" for row in reader]

# 1000 rows at a time, much faster than one by one
print("START TRANSACTION;")
for i in range(0, len(rows), 1000):
    print(f"INSERT INTO orders ({columns}) VALUES")
    print(",\n".join(rows[i:i + 1000]) + ";")
print("COMMIT;")
