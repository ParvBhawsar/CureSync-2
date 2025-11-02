-- Test script to verify login_history table
-- Run this in your DB Browser after logging in

-- Check if login_history table exists
SELECT name FROM sqlite_master WHERE type='table' AND name='login_history';

-- View all login records
SELECT * FROM login_history ORDER BY login_time DESC;

-- Count total logins
SELECT COUNT(*) as total_logins FROM login_history;

-- Count logins per user
SELECT username, COUNT(*) as login_count 
FROM login_history 
GROUP BY username 
ORDER BY login_count DESC;

-- Count logins per user type
SELECT user_type, COUNT(*) as count 
FROM login_history 
GROUP BY user_type;

-- View recent logins with formatted time
SELECT 
    id,
    username,
    user_type,
    login_time,
    datetime(login_time, 'localtime') as local_time
FROM login_history 
ORDER BY login_time DESC 
LIMIT 20;
