
DROP DATABASE IF EXISTS menu_data;
GO

CREATE DATABASE menu_data;
GO

USE menu_data;
GO


TRUNCATE TABLE restaurant_sales
GO

DROP TABLE restaurant_sales
GO

CREATE TABLE restaurant_sales (
    date DATETIME,
    bill_number VARCHAR(50),
    item_desc VARCHAR(255),
    quantity INT,
    rate DECIMAL(10,2),
    tax DECIMAL(10,2),
    discount DECIMAL(10,2),
    total DECIMAL(10,2),
    category VARCHAR(50)
);
GO


-- docker cp csv/menu-data-cleaned.csv sql_server_container:/var/opt/mssql/data/menu-data-cleaned.csv
BULK INSERT restaurant_sales
FROM '/var/opt/mssql/data/menu-data-cleaned.csv'
WITH
(
        FORMAT='CSV'
        , FIRSTROW=2
        , FIELDTERMINATOR = ','
        , ROWTERMINATOR = '\n'
        , TABLOCK
)
GO



UPDATE restaurant_sales
SET Category = TRIM(REPLACE(Category, CHAR(13), ''))
GO