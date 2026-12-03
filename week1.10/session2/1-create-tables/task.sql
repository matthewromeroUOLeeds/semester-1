-- CREATE TABLE loyalty_accounts (
--    account_id INT PRIMARY KEY,
--    customer_id INT,
--    email TEXT UNIQUE,
--    date_created DATE,
--    tier TEXT CHECK(tier IN ('bronze', 'silver', 'gold')),
--    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
-- );

-- CREATE TABLE rewards (
--     reward_id INT PRIMARY KEY,
--     name TEXT,
--     pointsCost INT,
--     tierRequired TEXT CHECK(tierRequired IN ('bronze', 'silver', 'gold'))
-- );

-- CREATE TABLE redemptions (
--     redemption_id INT PRIMARY KEY,
--     account_id INT,
--     reward_id INT,
--     point_cost INT,
--     FOREIGN KEY (account_id) REFERENCES loyalty_accounts(account_id),
--     FOREIGN KEY (reward_id) REFERENCES rewards(reward_id),
--     FOREIGN KEY (point_cost) REFERENCES rewards(pointsCost)
-- );

-- INSERT INTO loyalty_accounts (account_id, customer_id, email, date_created, tier) 
-- VALUES(1, 5, 'john.doe@example.com', '2023-01-01', 'bronze');


