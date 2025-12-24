-- User activity ranking
WITH user_activity AS (
    SELECT
        u.full_name,
        COUNT(t.transaction_id) AS transaction_count
    FROM users u
    JOIN wallets w ON u.user_id = w.user_id
    JOIN transactions t
      ON w.wallet_id IN (t.sender_wallet_id, t.receiver_wallet_id)
    GROUP BY u.full_name
)
SELECT *,
       RANK() OVER (ORDER BY transaction_count DESC) AS activity_rank
FROM user_activity;