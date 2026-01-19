
-- calendeer view 
CREATE VIEW gold.calender 
AS (
select *
  from 
    OPENROWSET(
       BULK 'abfss://silver@lalaadlsnewyear.dfs.core.windows.net/AdventureWorks_Calendar',
       FORMAT='PARQUET'

    )AS query1 )


-- customer view 
CREATE VIEW gold.customer 
AS (
select *
  from 
    OPENROWSET(
       BULK 'abfss://silver@lalaadlsnewyear.dfs.core.windows.net/AdventureWorks_Customers',
       FORMAT='PARQUET'

    )AS query1 )

    -- Product_Categories view 
CREATE VIEW gold.Product_Categories 
AS (
select *
  from 
    OPENROWSET(
       BULK 'abfss://silver@lalaadlsnewyear.dfs.core.windows.net/AdventureWorks_Product_Categories',
       FORMAT='PARQUET'

    )AS query1 )

    -- Product_Sub_Categories view 
CREATE VIEW gold.product_subcategories 
AS (
select *
  from 
    OPENROWSET(
       BULK 'abfss://silver@lalaadlsnewyear.dfs.core.windows.net/AdventureWorks_Product_Subcategories',
       FORMAT='PARQUET'

    )AS query1 )




    -- products view 
CREATE VIEW gold.products 
AS (
select *
  from 
    OPENROWSET(
       BULK 'abfss://silver@lalaadlsnewyear.dfs.core.windows.net/AdventureWorks_Products',
       FORMAT='PARQUET'

    )AS query1 )




    -- Returns view 
CREATE VIEW gold.returns 
AS (
select *
  from 
    OPENROWSET(
       BULK 'abfss://silver@lalaadlsnewyear.dfs.core.windows.net/AdventureWorks_Returns',
       FORMAT='PARQUET'

    )AS query1 )




    -- Sales2017 view 
CREATE VIEW gold.sales 
AS (
select *
  from 
    OPENROWSET(
       BULK 'abfss://silver@lalaadlsnewyear.dfs.core.windows.net/AdventureWorks_Sales_2017',
       FORMAT='PARQUET'

    )AS query1 )




    -- calendeer view 
CREATE VIEW gold.calender 
AS (
select *
  from 
    OPENROWSET(
       BULK 'abfss://silver@lalaadlsnewyear.dfs.core.windows.net/AdventureWorks_Calendar',
       FORMAT='PARQUET'

    )AS query1 )



