
import pandas as pd

# Load the CSV file
df = pd.read_csv("data/vendor_payments.csv")

# 1. Dataset shape
print("Dataset Shape:")
print(df.shape)

# 2. Column names
print("\nColumn Names:")
print(df.columns)

# 3. Data types
print("\nData Types:")
print(df.dtypes)

# 4. Missing values
print("\nMissing Values:")
print(df.isnull().sum())

# 5. First five records
print("\nFirst Five Records:")
print(df.head())
