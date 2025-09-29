CREATE DATABASE Agri_demand;
USE Agri_demand;
SELECT* FROM agri_sales; 
ALTER TABLE products
MODIFY Product_ID VARCHAR(50) PRIMARY KEY;
ALTER TABLE products 
MODIFY COLUMN Product_ID VARCHAR(50) NOT NULL;
ALTER TABLE agri_sales 
MODIFY COLUMN Product_ID VARCHAR(50) NOT NULL;
ALTER TABLE agri_sales
ADD CONSTRAINT fk_product
FOREIGN KEY (Product_ID) REFERENCES products(Product_ID);

SELECT COUNT(*) 
FROM agri_sales
WHERE Units_Sold IS NULL;

SELECT 
    s.Date,
    s.Product_ID,
    p.Category,
    s.Region,
    s.Units_Sold,
    s.Unit_Price,
    s.Discount,
    s.Revenue,
    s.Holiday,
    s.Temp,
    s.Rainfall,
    s.CPI_Index,
    p.Product_Name,
    p.Brand
FROM agri_sales s
JOIN products p
    ON s.Product_ID = p.Product_ID;

CREATE VIEW vw_agri_clean AS
SELECT 
    s.Date,
    s.Product_ID,
    p.Category,
    s.Region,
    s.Units_Sold,
    s.Unit_Price,
    s.Discount,
    s.Revenue,
    s.Holiday,
    s.Temp,
    s.Rainfall,
    s.CPI_Index,
    p.Product_Name,
    p.Brand
FROM agri_sales s
JOIN products p
    ON s.Product_ID = p.Product_ID;
    



