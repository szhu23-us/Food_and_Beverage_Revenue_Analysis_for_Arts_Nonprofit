/* This query provides an item-level sales summary for each product sold during an event, along with the corresponding profit margin for a specified time period. 
The report enabled business leaders to evaluate product profitability, 
identify high-performing and low-performing items, and optimize pricing, inventory, and product offerings to maximize overall revenue. */

SELECT BI.EVENT AS EVENT
,LAT.EVENT_START AS DATE
,LAT.GENRE AS GENRE
,BI.ITEM_NAME
,BI.ITEM_VARIATION
,BI.SKU
,BI.CATEGORY
,BI.ITEMS_SOLD
,BI.GROSS_SALES
,BI.ITEMS_REFUNDED
,BI.REFUNDS
,BI.DISCOUNTS_COMPS
,BI.NET_SALES
,BI.TAX
,BI.UNIT
,BI.UNITS_SOLD
,UNITS_REFUNDED
,ROUND((BI.GROSS_SALES/BI.ITEMS_SOLD),2) AS PRICE
,ROUND((BI.SKU*BI.UNITS_SOLD),2) AS COST
,ROUND((BI.GROSS_SALES - (BI.SKU*BI.ITEMS_SOLD)),2) AS PROFIT_DOLLAR
,ROUND((BI.GROSS_SALES - (BI.SKU*BI.ITEMS_SOLD))/NULLIF(BI.GROSS_SALES,0),2) AS PROFIT_PERCENT
FROM BY_ITEM BI
    LEFT JOIN LAT ON UPPER(BI.EVENT)=UPPER(LAT.ACT)
WHERE BI.GROSS_SALES > 0
AND LAT.EVENT_START BETWEEN '2026-05-01' AND '2026-05-31'
ORDER BY 2
;
