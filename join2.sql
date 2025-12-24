-- Find transactions between two specific wallets


SELECT
    t.transaction_id,
    su.full_name AS sender_name,
    ru.full_name AS receiver_name,
    t.amount,
    t.transaction_type,
    t.transaction_date
FROM transactions t
INNER JOIN wallets sw ON t.sender_wallet_id = sw.wallet_id
INNER JOIN users su ON sw.user_id = su.user_id
INNER JOIN wallets rw ON t.receiver_wallet_id = rw.wallet_id
INNER JOIN users ru ON rw.user_id = ru.user_id
WHERE t.sender_wallet_id = 1
  AND t.receiver_wallet_id = 2;