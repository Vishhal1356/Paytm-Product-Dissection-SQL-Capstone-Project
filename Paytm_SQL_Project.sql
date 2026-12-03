SELECT current_database();


-- Paytm Digital Payments: Academic SQL Case Study
-- Database: PostgreSQL
-- Scope: person-to-person transfers, merchant QR payments, bill payments
-- This is a simplified academic model, not Paytm's production database.

-- Creating Tables Required for Database creation.

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    full_name VARCHAR(80) NOT NULL,
    mobile_number VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(100),
    city VARCHAR(40),
    registration_date DATE
);

SELECT * FROM users;

CREATE TABLE bank_accounts (
    bank_account_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    bank_name VARCHAR(60) NOT NULL,
    account_last4 CHAR(4) NOT NULL,
    upi_id VARCHAR(80) UNIQUE,
    account_status VARCHAR(12) CHECK (account_status IN ('ACTIVE', 'INACTIVE'))
);

SELECT * FROM bank_accounts;

CREATE TABLE merchants (
    merchant_id INTEGER PRIMARY KEY,
    merchant_name VARCHAR(80) NOT NULL,
    category VARCHAR(40),
    city VARCHAR(40),
    qr_code_id VARCHAR(30) UNIQUE
);

SELECT * FROM merchants;

CREATE TABLE payment_methods (
    payment_method_id INTEGER PRIMARY KEY,
    method_name VARCHAR(30) UNIQUE NOT NULL
);

SELECT * FROM payment_methods;

CREATE TABLE billers (
    biller_id INTEGER PRIMARY KEY,
    biller_name VARCHAR(80) NOT NULL,
    biller_type VARCHAR(30) NOT NULL
);

SELECT * FROM billers;

CREATE TABLE transactions (
    transaction_id INTEGER PRIMARY KEY,
    sender_user_id INTEGER NOT NULL REFERENCES users(user_id),
    receiver_user_id INTEGER REFERENCES users(user_id),
    merchant_id INTEGER REFERENCES merchants(merchant_id),
    bank_account_id INTEGER REFERENCES bank_accounts(bank_account_id),
    payment_method_id INTEGER NOT NULL REFERENCES payment_methods(payment_method_id),
    transaction_type VARCHAR(25) NOT NULL
        CHECK (transaction_type IN ('P2P_TRANSFER', 'MERCHANT_PAYMENT', 'BILL_PAYMENT')),
    amount NUMERIC(10,2) NOT NULL CHECK (amount > 0),
    transaction_status VARCHAR(12) NOT NULL
        CHECK (transaction_status IN ('SUCCESS', 'FAILED', 'PENDING', 'REFUNDED')),
    transaction_time TIMESTAMP NOT NULL,
    remarks VARCHAR(100),
    CHECK (
        (transaction_type = 'P2P_TRANSFER' AND receiver_user_id IS NOT NULL AND merchant_id IS NULL)
        OR
        (transaction_type = 'MERCHANT_PAYMENT' AND merchant_id IS NOT NULL AND receiver_user_id IS NULL)
        OR
        (transaction_type = 'BILL_PAYMENT' AND receiver_user_id IS NULL AND merchant_id IS NULL)
    )
);

SELECT * FROM transactions;

CREATE TABLE bill_payments (
    bill_payment_id INTEGER PRIMARY KEY,
    transaction_id INTEGER UNIQUE NOT NULL REFERENCES transactions(transaction_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    biller_id INTEGER NOT NULL REFERENCES billers(biller_id),
    consumer_number VARCHAR(30) NOT NULL,
    bill_period VARCHAR(20),
    due_date DATE
);

SELECT * FROM bill_payments;

-- Sample records 

INSERT INTO users VALUES
(1, 'Aarav Patil', '9876500001', 'aarav@example.com', 'Pune', '2024-01-10'),
(2, 'Neha Shah', '9876500002', 'neha@example.com', 'Mumbai', '2024-02-15'),
(3, 'Rohan Kulkarni', '9876500003', 'rohan@example.com', 'Bengaluru', '2024-03-20'),
(4, 'Sara Khan', '9876500004', 'sara@example.com', 'Pune', '2024-04-05'),
(5, 'Vikram Joshi', '9876500005', 'vikram@example.com', 'Hyderabad', '2024-05-12');

SELECT * FROM users;

INSERT INTO bank_accounts VALUES
(101, 1, 'HDFC Bank', '1234', 'aarav@upi', 'ACTIVE'),
(102, 2, 'ICICI Bank', '2345', 'neha@upi', 'ACTIVE'),
(103, 3, 'State Bank of India', '3456', 'rohan@upi', 'ACTIVE'),
(104, 4, 'Axis Bank', '4567', 'sara@upi', 'ACTIVE'),
(105, 5, 'Kotak Mahindra Bank', '5678', 'vikram@upi', 'INACTIVE');

SELECT * FROM bank_accounts;

INSERT INTO merchants VALUES
(201, 'Green Basket', 'Grocery', 'Pune', 'QR-GREEN-01'),
(202, 'Metro Cafe', 'Food', 'Mumbai', 'QR-METRO-02'),
(203, 'City Pharmacy', 'Pharmacy', 'Bengaluru', 'QR-CITY-03');

SELECT * FROM merchants;

INSERT INTO payment_methods VALUES
(1, 'UPI'),
(2, 'QR'),
(3, 'BANK_TRANSFER');

SELECT * FROM payment_methods;

INSERT INTO billers VALUES
(301, 'Maharashtra Electricity Board', 'Electricity'),
(302, 'Airtel Prepaid', 'Mobile Recharge'),
(303, 'City Water Board', 'Water');

SELECT * FROM billers;

INSERT INTO transactions VALUES
(90001, 1, 2, NULL, 101, 1, 'P2P_TRANSFER', 1500.00, 'SUCCESS', '2026-11-01 10:15:00', 'Shared rent'),
(90002, 2, NULL, 201, 102, 2, 'MERCHANT_PAYMENT', 850.00, 'SUCCESS', '2026-11-01 12:30:00', 'Grocery purchase'),
(90003, 3, 1, NULL, 103, 1, 'P2P_TRANSFER', 500.00, 'FAILED', '2026-11-02 09:10:00', 'Lunch share'),
(90004, 4, NULL, 202, 104, 2, 'MERCHANT_PAYMENT', 620.00, 'SUCCESS', '2026-11-02 19:45:00', 'Cafe payment'),
(90005, 1, NULL, NULL, 101, 1, 'BILL_PAYMENT', 1200.00, 'SUCCESS', '2026-11-03 08:20:00', 'Electricity bill'),
(90006, 5, 2, NULL, 105, 3, 'P2P_TRANSFER', 2000.00, 'PENDING', '2026-11-03 11:00:00', 'Transfer'),
(90007, 3, NULL, 203, 103, 2, 'MERCHANT_PAYMENT', 430.00, 'SUCCESS', '2026-11-04 14:05:00', 'Pharmacy purchase'),
(90008, 2, NULL, NULL, 102, 1, 'BILL_PAYMENT', 399.00, 'SUCCESS', '2026-11-04 16:30:00', 'Mobile recharge'),
(90009, 4, 3, NULL, 104, 1, 'P2P_TRANSFER', 750.00, 'SUCCESS', '2026-11-05 20:00:00', 'Dinner share'),
(90010, 1, NULL, 201, 101, 2, 'MERCHANT_PAYMENT', 1250.00, 'REFUNDED', '2026-11-06 13:25:00', 'Returned items');

SELECT * FROM transactions;

INSERT INTO bill_payments VALUES
(7001, 90005, 1, 301, 'MSEB-100045', 'October 2026', '2026-11-10'),
(7002, 90008, 2, 302, '9822000002', 'November 2026', '2026-11-08');

SELECT * FROM bill_payments;

-- BUSINESS QUESTIONS AND SQL QUERIES

-- Q1. Display all registered users.
SELECT * FROM users;

-- Q2. Show users and their active bank accounts.
SELECT u.full_name, b.bank_name, b.account_last4, b.upi_id
FROM users u
JOIN bank_accounts b ON u.user_id = b.user_id
WHERE b.account_status = 'ACTIVE';

-- Q3. Display all successful transactions.
SELECT *
FROM transactions
WHERE transaction_status = 'SUCCESS';

-- Q4. Find the total value of successful transactions.
SELECT SUM(amount) AS successful_amount
FROM transactions
WHERE transaction_status = 'SUCCESS';

-- Q5. Count transactions by their current status.
SELECT transaction_status, COUNT(*) AS total_transactions
FROM transactions
GROUP BY transaction_status
ORDER BY total_transactions DESC;

-- Q6. Find the total successful amount paid by each user.
SELECT u.full_name, SUM(t.amount) AS total_paid
FROM users u
JOIN transactions t ON u.user_id = t.sender_user_id
WHERE t.transaction_status = 'SUCCESS'
GROUP BY u.user_id, u.full_name
ORDER BY total_paid DESC;

-- Q7. Find the highest-value transaction.
SELECT transaction_id, transaction_type, amount, transaction_status
FROM transactions
ORDER BY amount DESC
LIMIT 1;

-- Q8. Calculate successful collections for each merchant.
SELECT m.merchant_name, SUM(t.amount) AS total_collection
FROM merchants m
JOIN transactions t ON m.merchant_id = t.merchant_id
WHERE t.transaction_status = 'SUCCESS'
GROUP BY m.merchant_id, m.merchant_name
ORDER BY total_collection DESC;

-- Q9. Count successful payments received by each merchant.
SELECT m.merchant_name, COUNT(t.transaction_id) AS payment_count
FROM merchants m
LEFT JOIN transactions t
    ON m.merchant_id = t.merchant_id
   AND t.transaction_status = 'SUCCESS'
GROUP BY m.merchant_id, m.merchant_name;

-- Q10. Show sender and receiver names for person-to-person transfers.
SELECT t.transaction_id,
       sender.full_name AS sender_name,
       receiver.full_name AS receiver_name,
       t.amount,
       t.transaction_status
FROM transactions t
JOIN users sender ON t.sender_user_id = sender.user_id
JOIN users receiver ON t.receiver_user_id = receiver.user_id
WHERE t.transaction_type = 'P2P_TRANSFER';

-- Q11. Find failed and pending transactions that may need follow-up.
SELECT transaction_id, sender_user_id, amount, transaction_status
FROM transactions
WHERE transaction_status IN ('FAILED', 'PENDING');

-- Q12. Display bill payment details with user and biller names.
SELECT bp.bill_payment_id, u.full_name, bl.biller_name,
       bp.consumer_number, t.amount, t.transaction_status
FROM bill_payments bp
JOIN users u ON bp.user_id = u.user_id
JOIN billers bl ON bp.biller_id = bl.biller_id
JOIN transactions t ON bp.transaction_id = t.transaction_id;

-- Q13. Find successful payment value by payment method.
SELECT pm.method_name, SUM(t.amount) AS total_amount
FROM payment_methods pm
JOIN transactions t ON pm.payment_method_id = t.payment_method_id
WHERE t.transaction_status = 'SUCCESS'
GROUP BY pm.method_name;

-- Q14. Find users who made more than one successful transaction.
SELECT u.full_name, COUNT(*) AS successful_transaction_count
FROM users u
JOIN transactions t ON u.user_id = t.sender_user_id
WHERE t.transaction_status = 'SUCCESS'
GROUP BY u.user_id, u.full_name
HAVING COUNT(*) > 1;

-- Q15. Calculate the average successful transaction amount.
SELECT ROUND(AVG(amount), 2) AS average_amount
FROM transactions
WHERE transaction_status = 'SUCCESS';

-- Q16. Show daily transaction count and successful transaction value.
SELECT DATE(transaction_time) AS transaction_date,
       COUNT(*) AS transaction_count,
       SUM(CASE WHEN transaction_status = 'SUCCESS' THEN amount ELSE 0 END) AS successful_value
FROM transactions
GROUP BY DATE(transaction_time)
ORDER BY transaction_date;

-- Q17. Compare successful merchant collections by merchant category.
SELECT m.category, SUM(t.amount) AS category_collection
FROM merchants m
JOIN transactions t ON m.merchant_id = t.merchant_id
WHERE t.transaction_status = 'SUCCESS'
GROUP BY m.category
ORDER BY category_collection DESC;

-- Q18. Find transactions whose amount is above the overall average.
SELECT transaction_id, transaction_type, amount
FROM transactions
WHERE amount > (SELECT AVG(amount) FROM transactions);

-- Q19. Rank users by their successful outgoing payment amount.
SELECT u.full_name,
       SUM(t.amount) AS total_paid,
       DENSE_RANK() OVER (ORDER BY SUM(t.amount) DESC) AS payment_rank
FROM users u
JOIN transactions t ON u.user_id = t.sender_user_id
WHERE t.transaction_status = 'SUCCESS'
GROUP BY u.user_id, u.full_name;

-- Q20. Calculate transaction success rate for each transaction type.
SELECT transaction_type,
       COUNT(*) AS total_attempts,
       COUNT(*) FILTER (WHERE transaction_status = 'SUCCESS') AS successful_count,
       ROUND(
           100.0 * COUNT(*) FILTER (WHERE transaction_status = 'SUCCESS') / COUNT(*),
           2
       ) AS success_rate_percentage
FROM transactions
GROUP BY transaction_type;




