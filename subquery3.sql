-- Wallets with NO transactions (using NOT EXISTS)

SELECT 
    w.wallet_id,
    u.full_name
FROM wallets w
JOIN users u ON w.user_id = u.user_id
WHERE NOT EXISTS (
    SELECT 1
    FROM transactions t
    WHERE t.sender_wallet_id = w.wallet_id
       OR t.receiver_wallet_id = w.wallet_id
);

