-- Tạo database
CREATE DATABASE bankdb;

\c bankdb;

-- Tạo bảng
CREATE TABLE accounts (
                          account_id SERIAL PRIMARY KEY,
                          owner_name VARCHAR(100),
                          balance NUMERIC(10,2)
);

-- Dữ liệu mẫu
INSERT INTO accounts(owner_name, balance)
VALUES
    ('A', 500.00),
    ('B', 300.00);

-- Kiểm tra dữ liệu ban đầu
SELECT account_id,
       owner_name,
       balance
FROM accounts;

-- Chuyển 100 từ A sang B

BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 100
WHERE account_id = 2;

COMMIT;

-- Kiểm tra kết quả
SELECT account_id,
       owner_name,
       balance
FROM accounts
ORDER BY account_id;

-- Đưa dữ liệu về trạng thái ban đầu


UPDATE accounts
SET balance = 500
WHERE account_id = 1;

UPDATE accounts
SET balance = 300
WHERE account_id = 2;

-- Kiểm tra
SELECT account_id,
       owner_name,
       balance
FROM accounts
ORDER BY account_id;

-- MÔ PHỎNG LỖI VÀ ROLLBACK

BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 100
WHERE account_id = 999;

ROLLBACK;

-- Kiểm tra sau rollback
SELECT account_id,
       owner_name,
       balance
FROM accounts
ORDER BY account_id;