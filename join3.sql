   -- Create a self-join to find transfer pairs (sender and receiver wallets)
   
   SELECT
    t.transaction_id,
    sw.wallet_id AS sender_wallet,
    rw.wallet_id AS receiver_wallet,
    t.amount,
    t.transaction_date
FROM transactions t
JOIN wallets sw ON t.sender_wallet_id = sw.wallet_id
JOIN wallets rw ON t.receiver_wallet_id = rw.wallet_id
WHERE t.transaction_type = 'TRANSFER';

