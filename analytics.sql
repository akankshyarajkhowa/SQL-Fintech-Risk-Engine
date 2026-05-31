-- =================================================================================
-- PROJECT: Fintech Transaction Integrity & Risk Engine
-- DESCRIPTION: Production-grade SQL for Fintech Operations & Data Quality
-- =================================================================================

-- 1. COHORT ANALYSIS (Aggregations)
-- Understand the average transaction volume by merchant category.
SELECT m.category, COUNT(t.txn_id) as total_txns, AVG(t.amount) as avg_txn_value
FROM Transactions t
JOIN Merchants m ON t.merchant_id = m.merchant_id
GROUP BY m.category;

-- 2. DATA QUALITY AUDIT (Orphaned records)
-- Identify accounts with no associated user (Potential system error)
SELECT a.account_id 
FROM Accounts a
LEFT JOIN Users u ON a.user_id = u.user_id
WHERE u.user_id IS NULL;

-- 3. RISK MIGRATION: 30-Day Spending Trend (Window Function)
-- Moving average of spending for each user to spot outliers
SELECT 
    user_id,
    txn_time,
    amount,
    AVG(amount) OVER (PARTITION BY user_id ORDER BY txn_time ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) as moving_avg
FROM Transactions t
JOIN Accounts a ON t.account_id = a.account_id;

-- 4. FRAUD DETECTION (Velocity - Complex Anomaly Detection)
-- Flagging users with > 3 transactions within 30 minutes.
WITH TransactionVelocity AS (
    SELECT 
        account_id,
        txn_time,
        LAG(txn_time) OVER (PARTITION BY account_id ORDER BY txn_time) as prev_txn_time
    FROM Transactions
)
SELECT 
    account_id,
    COUNT(*) as rapid_fire_count
FROM TransactionVelocity
WHERE (strftime('%s', txn_time) - strftime('%s', prev_txn_time)) < 1800
GROUP BY account_id
HAVING rapid_fire_count >= 3;
