-- learn foreign key, reference and join
SELECT users.name,
    rides.destination
FROM rides
    JOIN users ON rides.user_id = users.id;