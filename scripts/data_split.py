import pandas as pd

# Load original dataset
df = pd.read_csv("../data/ecommerce_orders.csv")

# Convert order_date to datetime
df['order_date'] = pd.to_datetime(df['order_date'])

# -----------------------------
# 1️⃣ Customers Table
# -----------------------------
customers = df[['user_id', 'country', 'customer_segment']].drop_duplicates()
customers.columns = ['customer_id', 'country', 'customer_segment']

# -----------------------------
# 2️⃣ Products Table
# -----------------------------
products = df[['product_id', 'category', 'price']].drop_duplicates()

# -----------------------------
# 3️⃣ Orders Table
# -----------------------------
orders = df[['order_id', 'user_id', 'order_date']].drop_duplicates()
orders.columns = ['order_id', 'customer_id', 'order_date']

# -----------------------------
# 4️⃣ Order Items Table
# -----------------------------
order_items = df[['order_id', 'product_id', 'qty']]
order_items.columns = ['order_id', 'product_id', 'quantity']

# Save new CSV files
customers.to_csv("../data/customers.csv", index=False)
products.to_csv("../data/products.csv", index=False)
orders.to_csv("../data/orders.csv", index=False)
order_items.to_csv("../data/order_items.csv", index=False)

print("✅ Data successfully split into normalized tables!")