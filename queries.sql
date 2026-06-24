-- learn queries
-- INSERT INTO users(name)
-- VALUES('Alice Johnson'),
--     ('Bob Brown'),
--     ('Charlie Davis');
-- get all users    
-- SELECT *
-- FROM users;
-- get in order by id
-- SELECT *
-- FROM users
-- ORDER BY id;
-- get in descending order by id
-- SELECT *
-- FROM users
-- ORDER BY id DESC;
-- get by limit
-- SELECT *
-- FROM users
-- ORDER BY id DESC
-- LIMIT 2;
-- get by limit and offset
SELECT *
FROM users
LIMIT 10 OFFSET 1;