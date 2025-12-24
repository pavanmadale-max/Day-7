-- Top 5 wallets by transaction count

SELECT 
    w.wallet_id,
    COUNT(t.transaction_id) AS transaction_count
FROM wallets w
JOIN transactions t
  ON w.wallet_id IN (t.sender_wallet_id, t.receiver_wallet_id)
GROUP BY w.wallet_id
ORDER BY transaction_count DESC
LIMIT 5;


