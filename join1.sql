-- List all users with their wallet balances (LEFT JOIN)
SELECT 
    u.user_id,
    u.full_name,
    w.wallet_id,
    w.balance
FROM users u
LEFT JOIN wallets w ON u.user_id = w.user_id;


