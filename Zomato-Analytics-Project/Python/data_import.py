
from pathlib import Path
import pandas as pd
from sqlalchemy import create_engine, URL, text
from getpass import getpass

# Load Excel dataset
file_path = Path(__file__).resolve().parents[1] / "Dataset" / "Zomato_Dataset.xlsx"

df = pd.read_excel(file_path, sheet_name="Data")
country = pd.read_excel(file_path, sheet_name="Country")

# Connect to MySQL
engine = create_engine(URL.create(
    "mysql+pymysql",
    username="root",
    password=getpass("Enter MySQL password: "),
    host="localhost",
    port=3306
))

# Create database
with engine.begin() as conn:
    conn.execute(text("CREATE DATABASE IF NOT EXISTS zomato"))

print("MySQL connected successfully!")

# Connect to Zomato database
engine = create_engine(
    engine.url.set(database="zomato")
)

# Import restaurant data
df.to_sql("data", engine,
          if_exists="fail", index=False)

# Import country data
country.to_sql("country", engine,
               if_exists="fail", index=False)

print("Dataset loaded successfully!")
print("Total Restaurants:", len(df))
print("Total Countries:", len(country))

engine.dispose()

