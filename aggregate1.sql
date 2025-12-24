-- Total transaction volume per user per month
SELECT
    u.full_name,
    DATE_FORMAT(t.transaction_date, '%Y-%m') AS month,
    SUM(t.amount) AS total_amount
FROM transactions t
JOIN wallets w ON t.sender_wallet_id = w.wallet_id
JOIN users u ON w.user_id = u.user_id
GROUP BY u.full_name, month
ORDER BY month;

