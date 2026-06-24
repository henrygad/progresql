DROP TABLE IF EXISTS products;
CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    price INTEGER NOT NULL,
    in_stock BOOLEAN DEFAULT TRUE
);
INSERT INTO products (name, price)
VALUES ('Iphone 14 pro max', 12000),
    ('mackbook pro 16 inch', 15000),
    ('samsung galaxy s23 ultra', 10000);
SELECT *
FROM products;
UPDATE products
SET in_stock = FALSE
WHERE ID = 1;
SELECT *
FROM products;