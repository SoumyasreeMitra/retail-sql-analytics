import pandas as pd

df = pd.read_csv("../data/ecommerce_orders.csv")

print("Shape of dataset:")
print(df.shape)

print("\nColumns:")
print(df.columns)

print("\nFirst 5 rows:")
print(df.head())

print("\nMissing values:")
print(df.isnull().sum())