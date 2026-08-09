

USE menu_data;
GO


SELECT COUNT(
DISTINCT bill_number
)
FROM restaurant_sales
GO


SELECT
date
,bill_number
, COUNT(*) bill_items_count
, SUM(quantity) bill_items_quantity_sum
, SUM(rate * quantity) bill_items_rate_sum
, SUM(tax) bill_tax_sum
, SUM(total) bill_total_sum
FROM restaurant_sales
GROUP BY bill_number, date
ORDER BY date
GO



with bill_total as (
SELECT
date
    ,bill_number
    , COUNT(*) bill_items_count
    , SUM(quantity) bill_items_quantity_sum
    , SUM(rate * quantity) bill_items_rate_sum
    , SUM(tax) bill_tax_sum
    , SUM(total) bill_total_sum
FROM restaurant_sales
GROUP BY bill_number, date
)
SELECT 
    AVG(bill_items_rate_sum)
    , AVG(bill_tax_sum)
    , AVG(bill_total_sum)
FROM bill_total
GO


SELECT
item_desc
, COUNT(*) items_count
FROM restaurant_sales
GROUP BY item_desc
ORDER BY items_count DESC
GO



SELECT
    -- TOP(30)
    a.item_desc AS Product1,
    b.item_desc AS Product2,
    COUNT(*) AS Times_Bought_Together,
    COUNT(*) * 1.0 / (SELECT COUNT(DISTINCT bill_number) FROM restaurant_sales) AS "Support(popularity)"
FROM restaurant_sales a
JOIN restaurant_sales b
    ON a.bill_number = b.bill_number
   AND a.item_desc < b.item_desc
GROUP BY
    a.item_desc,
    b.item_desc
ORDER BY Times_Bought_Together DESC;
GO