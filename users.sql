-- drop user table if it exists
DROP TABLE IF EXISTS users;
-- create a new users table
CREATE TABLE IF NOT EXISTS users(
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);
-- insert a new value into the users table;
INSERT INTO users (name)
VALUES('John Doe'),
    ('Jane Smith');
--- fetch user data
SELECT *
FROM users;
-- alter users table and add a new email column 
ALTER TABLE users
ADD COLUMN email TEXT UNIQUE;
--- fetch user data
SELECT *
FROM users;