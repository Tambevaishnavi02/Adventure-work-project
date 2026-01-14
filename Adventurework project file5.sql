Create database Adventureworks;
use Adventureworks;

select*from dimcustomer;
select*from dimdate;
show tables;
-- I)
create table sales as 
select 
	salesorderNumber,
    orderdate,
    productkey,
    customerkey,
    UnitPriceDiscountPct,
    orderQuantity,
    unitprice
from factinternetsales

union All

select
SalesOrderNumber,
OrderDate,
productkey,
customerkey,
UnitPriceDiscountPct,
orderquantity,
UnitPrice
from fact_internet_sales_new;

-- II)
SELECT
	C.ProductCategorykey,
    C.EnglishProductCategoryName AS CategoryName,
    S.EnglishProductSubcategoryName AS SubcategoryName
FROM dimproductsubcategory S
JOIN dimproductcategory C
    ON S.ProductCategoryKey = C.ProductCategoryKey;
    
    
    
-- Q1)Top 10 Products 
Select productkey, EnglishProductName
from dimproduct
limit 10;
    
select 
    s. SalesOrderNumber,
    s. productkey,
    p.EnglishproductName
from factinternetsales s 
join dimproduct p on s.productkey =
p.productkey
limit 10;
    
create view Sales_with_ProductName AS 
select 
	s.*,
	p.EnglishProductName
from factinternetsales s 
join dimproduct p ON s.productkey =
p.productkey;

select * from sales_with_productName
limit 10;

-- Q2)
select customerkey,FirstName,LastName
from dimcustomer
limit 5;

select 
     s.SalesOrderNumber,
     S.customerkey,
     concat(c.FirstName, ' ',
c.LastName) AS CustomerName
FROM Factinternetsales s 
join dimcustomer c ON s.Customerkey = 
c.customerkey
limit 10;

create view sales_with_customername AS 
select
     s.*,
     concat(c.FirstName,' ',
     c.LastName) AS customerName
from factinternetsales s 
join dimcustomer c ON s.customerkey =
c.customerkey;
     
select salesorderNumber, Customerkey,
CustomerName
from sales_with_customername
limit 10;
     
-- Q3)
select salesorderNumber,orderdatekey
from factinternetsales
limit 5;
     
select
	salesorderNumber,
	OrderDatekey,
left(OrderDateKey, 6) as
OrderDate_YYYYMM
FROM factinternetsales
limit 10;
         
create view sales_with_dateformat AS 
select 
	s.*,
left(S.orderdatekey, 6) as
orderdate_YYYYMM
FROM factinternetsales s;
         
Select salesorderNumber,orderdatekey,
orderdate_YYYYMM
from sales_with_dateformat
limit 10;
   
-- Q4)
Select salesorderNumber, unitprice,
orderquantity
from factinternetsales
limit 5;
   
select 
	salesorderNumber,
	unitprice,
	orderquantity,
	(unitprice * orderquantity) AS 
	salesAmount
from factinternetsales
limit 10;
    
create view sales_with_amount AS 
select 
	s.*,
    (s.unitprice*s.orderquantity) AS 
salesAmount 
from factinternetsales s;
    
select salesorderNumber,unitprice,
orderquantity,salesAmount
from sales_with_Amount
limit 10;

-- Q5)
SELECT SalesOrderNumber, UnitPrice, OrderQuantity, ProductstandardCost
FROM factinternetsales
LIMIT 5;

SELECT 
    SalesOrderNumber,
    UnitPrice,
    OrderQuantity,
    ProductStandardCost, 
    (UnitPrice * OrderQuantity) AS SalesAmount,
    ((UnitPrice * OrderQuantity) - ProductStandardCost) AS Profit
FROM factinternetsales
LIMIT 10;

CREATE VIEW sales_with_profit AS
SELECT 
    s.*,
    (s.UnitPrice * s.OrderQuantity) AS SalesAmount,
    ((s.UnitPrice * s.OrderQuantity) - s.ProductstandardCost) AS Profit
FROM factinternetsales s;
    
SELECT SalesOrderNumber, UnitPrice, OrderQuantity,ProductstandardCost, SalesAmount, Profit
FROM sales_with_profit
LIMIT 10;


-- Q6)
SELECT SalesOrderNumber, UnitPrice, UnitPriceDiscountPct, OrderQuantity
FROM factinternetsales
LIMIT 5;

SELECT 
    SalesOrderNumber,
    UnitPrice,
    UnitPriceDiscountPct,
    OrderQuantity,
    (UnitPrice * UnitPriceDiscountPct * OrderQuantity) AS Discount
FROM factinternetsales
LIMIT 10;

CREATE VIEW sales_with_discount AS
SELECT 
    s.*,
    (s.UnitPrice * s.UnitPriceDiscountPct * s.OrderQuantity) AS Discount
FROM factinternetsales s;

SELECT SalesOrderNumber, UnitPrice, UnitPriceDiscountPct, OrderQuantity, Discount
FROM sales_with_discount
LIMIT 10;




