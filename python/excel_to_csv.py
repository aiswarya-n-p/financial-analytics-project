import pandas as pd
import os

file_path = "Financial_Data_Project.xlsx"

# Read all worksheets
sheets = pd.read_excel(file_path, sheet_name=None)

# Create output folder
output_folder = "CSV_Files"
os.makedirs(output_folder, exist_ok=True)

# Export each worksheet
for sheet_name, df in sheets.items():
    output_path = os.path.join(output_folder, f"{sheet_name}.csv")
    df.to_csv(output_path, index=False, encoding="utf-8-sig")
    print(f"{sheet_name}: {len(df)} rows exported")

print("\nAll worksheets converted successfully!")