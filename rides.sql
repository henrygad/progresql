SELECT *
FROM users;
DROP TABLE IF EXISTS rides;
CREATE TABLE IF NOT EXISTS rides(
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    destination TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
INSERT INTO rides (user_id, destination)
VALUES (1, 'New York'),
    (1, 'Los Angeles');
SELECT *
FROM rides;