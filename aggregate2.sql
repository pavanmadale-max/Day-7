-- Daily transaction summary with running totals 

SELECT 
    DATE(transaction_date) AS day,
    SUM(amount) AS daily_total,
    SUM(SUM(amount)) OVER (ORDER BY DATE(transaction_date)) AS running_total
FROM transactions
GROUP BY day;

