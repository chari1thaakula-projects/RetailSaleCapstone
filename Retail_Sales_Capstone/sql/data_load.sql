USE RetailNovaDB;
GO

BULK INSERT customers
FROM 'C:\Retail_Sales_Capstone\data\cleaned\customers_cleaned.csv'
WITH (
   FORMAT = 'CSV',
   FIRSTROW = 2,
   FIELDTERMINATOR = ',',
   ROWTERMINATOR = '\n'
   );

BULK INSERT products
FROM 'C:\Retail_Sales_Capstone\data\cleaned\products_cleaned.csv'
WITH (
   FORMAT = 'CSV',
   FIRSTROW = 2,
   FIELDTERMINATOR = ',',
   ROWTERMINATOR = '\n'
   );

BULK INSERT stores
FROM 'C:\Retail_Sales_Capstone\data\cleaned\stores_cleaned.csv'
WITH (
   FORMAT = 'CSV',
   FIRSTROW = 2,
   FIELDTERMINATOR = ',',
   ROWTERMINATOR = '\n'
   );

BULK INSERT sales
FROM 'C:\Retail_Sales_Capstone\data\cleaned\sales_cleaned.csv'
WITH (
   FORMAT = 'CSV',
   FIRSTROW = 2,
   FIELDTERMINATOR = ',',
   ROWTERMINATOR = '\n'
   );

BULK INSERT returns
FROM 'C:\Retail_Sales_Capstone\data\cleaned\returns_cleaned.csv'
WITH (
   FORMAT = 'CSV',
   FIRSTROW = 2,
   FIELDTERMINATOR = ',',
   ROWTERMINATOR = '\n'
   );

