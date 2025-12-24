   -- Find users with wallet balance above average
SELECT 
    u.full_name,
    w.balance
FROM wallets w
JOIN users u ON w.user_id = u.user_id
WHERE w.balance > (
    SELECT AVG(balance) FROM wallets
);
