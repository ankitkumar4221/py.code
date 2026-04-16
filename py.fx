Python 3.14.4 (tags/v3.14.4:23116f9, Apr  7 2026, 14:10:54) [MSC v.1944 64 bit (AMD64)] on win32
Type "help", "copyright", "credits" or "license" for more information.
>>> import pandas as pd
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import pandas as pd
ModuleNotFoundError: No module named 'pandas'
>>>
>>> # 1. डट बनन (जस Excel स आय ह)
>>> data = {
...     'OrderID': [101, 102, 103, 104, 105],
...         'Product': ['Laptop', 'Mouse', 'Monitor', 'Laptop', 'Keyboard'],
...             'Sales': [50000, 1500, 12000, 48000, None],  # एक वलय खल (None) ह
...                 'City': ['Delhi', 'Mumbai', 'Delhi', 'Bangalore', 'Mumbai']
...                 }
>>>
>>> df = pd.DataFrame(data)
Traceback (most recent call last):
  File "<python-input-5>", line 1, in <module>
    df = pd.DataFrame(data)
         ^^
NameError: name 'pd' is not defined. Did you mean: 'id'?
>>>
>>> # 2. डट कलनग (Missing Value भरन)
>>> # हमन सख थ क खल डट कम खरब करत ह
>>> df['Sales'] = df['Sales'].fillna(df['Sales'].mean())
Traceback (most recent call last):
  File "<python-input-9>", line 1, in <module>
    df['Sales'] = df['Sales'].fillna(df['Sales'].mean())
                  ^^
NameError: name 'df' is not defined
>>>
>>> # 3. डट फलटर करन (जस SQL म WHERE Product='Laptop')
>>> laptops = df[df['Product'] == 'Laptop']
Traceback (most recent call last):
  File "<python-input-12>", line 1, in <module>
    laptops = df[df['Product'] == 'Laptop']
              ^^
NameError: name 'df' is not defined
>>>
>>> # 4. डट गरपग (जस SQL म GROUP BY City)
>>> city_sales = df.groupby('City')['Sales'].sum().reset_index()
Traceback (most recent call last):
  File "<python-input-15>", line 1, in <module>
    city_sales = df.groupby('City')['Sales'].sum().reset_index()
                 ^^
NameError: name 'df' is not defined
>>>
>>> # 5. रजलट दखन
>>> print("--- Cleaned Data ---")
--- Cleaned Data ---
>>> print(df)
Traceback (most recent call last):
  File "<python-input-19>", line 1, in <module>
    print(df)
          ^^
NameError: name 'df' is not defined
>>> print("\n--- Total Sales by City ---")

--- Total Sales by City ---
>>> print(city_sales)
Traceback (most recent call last):
  File "<python-input-21>", line 1, in <module>
    print(city_sales)
          ^^^^^^^^^^
NameError: name 'city_sales' is not defined
>>>
>>> # 6. फइल क Excel म सव करन (Export)
>>> # df.to_excel('Final_Report.xlsx', index=False)
>>>
