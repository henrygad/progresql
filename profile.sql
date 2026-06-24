-- learn one-to-one relationship between users and profiles
DROP TABLE IF EXISTS profiles;
CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL,
    bio TEXT,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
INSERT INTO profiles (user_id, bio)
VALUES (1, 'Software Developer');
SELECT *
FROM profiles;