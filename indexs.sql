--  learn indexs 
-- CREATE INDEX idx_rides_user_id ON rides(user_id);
SELECT indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'rides';
EXPLAIN
SELECT *
FROM rides
WHERE user_id = 1;