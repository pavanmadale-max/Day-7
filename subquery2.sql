-- List transactions greater than the user's average transaction 

SELECT 
    t.transaction_id,
    u.full_name,
    t.amount
FROM transactions t
JOIN wallets w ON t.sender_wallet_id = w.wallet_id
JOIN users u ON w.user_id = u.user_id
WHERE t.amount > (
    SELECT AVG(t2.amount)
    FROM transactions t2
    WHERE t2.sender_wallet_id = t.sender_wallet_id
);
