-- learn uuid
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE TABLE IF NOT EXISTS customers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL
);
-- 
INSERT INTO customers (name)
VALUES ('Henry');
-- 
SELECT *
FROM customers;