-- Monthly transaction trend analysis
WITH monthly_transactions AS (
    SELECT
        DATE_FORMAT(transaction_date, '%Y-%m') AS month,
        SUM(amount) AS total_amount
    FROM transactions
    GROUP BY month
)
SELECT *
FROM monthly_transactions
ORDER BY month;




