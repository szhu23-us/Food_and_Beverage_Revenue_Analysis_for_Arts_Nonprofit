/* This query returns the total number of transactions for each event, along with the corresponding entertainment genre, for a specified date range. 
The report enabled business leaders to evaluate event attendance and purchasing activity, compare transaction volume across genres, 
and identify high-performing events to support future scheduling and marketing decisions.*/

SET START_DATE = '2026-06-01';
SET END_DATE = '2026-06-30';

SELECT BT.EVENT
,LAT.GENRE
,COUNT(DISTINCT BT.TRANSACTION_ID) AS TRANSACTIONS_COUNT
FROM BY_TRANS BT JOIN LAT
    ON UPPER(BT.EVENT)=UPPER(LAT.ACT)
WHERE LAT.EVENT_START BETWEEN $START_DATE AND $END_DATE
GROUP BY ALL
ORDER BY 3 DESC
;
