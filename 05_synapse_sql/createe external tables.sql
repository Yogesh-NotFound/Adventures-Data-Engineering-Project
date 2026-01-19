-- CREATE master key 

CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'sarkar@1234'

-- crete external, connection 

CREATE DATABASE SCOPED CREDENTIAL lala_cred
WITH IDENTITY = 'Managed Identity'
   
-- creaate external data source 


CREATE EXTERNAL DATA SOURCE source_silver
  WITH (
    LOCATION ='abfss://silver@lalaadlsnewyear.dfs.core.windows.net/',
    CREDENTIAL = lala_cred

  )



CREATE EXTERNAL DATA SOURCE source_gold
  WITH (
    LOCATION ='abfss://gold@lalaadlsnewyear.dfs.core.windows.net/',
    CREDENTIAL = lala_cred

  )  

CREATE EXTERNAL FILE FORMAT format_parquet
WITH
(

FORMAT_TYPE = PARQUET,
DATA_COMPRESSION = 'org.apache.hadoop.io.compress.SnappyCodec'
)




-- CRATING EXTERNALS TABLES FOR GOLD LAYER ON TOP OF VIEWS WHICH WE HAVE CREATED ALREADY IN PREVIOUS SCRIPT

CREATE EXTERNAL TABLE gold.extsales
WITH
(

LOCATION = 'extsales',
DATA_SOURCE = source_gold,
FILE_FORMAT = format_parquet

)
AS
SELECT * FROM gold.sales

I
-- create external table of customers 
CREATE EXTERNAL TABLE gold.extcustomers
WITH
(

LOCATION = 'extcustomers',
DATA_SOURCE = source_gold,
FILE_FORMAT = format_parquet

)
AS
SELECT * FROM gold.customer

-- create externasl table of prodcuts
CREATE EXTERNAL TABLE gold.extproducts
WITH
(

LOCATION = 'extproducts',
DATA_SOURCE = source_gold,
FILE_FORMAT = format_parquet

)
AS
SELECT * FROM gold.products

-- create table of categories

CREATE EXTERNAL TABLE gold.extProduct_Categories
WITH
(

LOCATION = 'extProduct_Categories',
DATA_SOURCE = source_gold,
FILE_FORMAT = format_parquet

)
AS
SELECT * FROM gold.Product_Categories


-- cretae exrernal  table of returns 

CREATE EXTERNAL TABLE gold.extreturns
WITH
(

LOCATION = 'extreturns',
DATA_SOURCE = source_gold,
FILE_FORMAT = format_parquet

)
AS
SELECT * FROM gold.returns



