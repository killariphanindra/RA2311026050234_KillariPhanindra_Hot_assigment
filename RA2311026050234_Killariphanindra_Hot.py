import pandas as pd

# Parsing table data
data = {
    'Grammar': ['G1', 'G2', 'G3'],
    'Rows': [5, 6, 4],
    'Columns': [5, 6, 4],
    'Filled_Entries': [12, 28, 5]
}

# Create dataframe
df = pd.DataFrame(data)

# Calculate total entries
df['Total_Entries'] = df['Rows'] * df['Columns']

# Calculate density
df['Parsing_Table_Density'] = (
    df['Filled_Entries'] / df['Total_Entries']
)

# Threshold value
threshold = 0.50

# Generate flag
df['Is_Table_Complex'] = df['Parsing_Table_Density'].apply(
    lambda x: 'YES' if x > threshold else 'NO'
)

# Print result
print("\nPredictive Parsing Table Complexity\n")
print(df)