-- learn how to select data with conditions
SELECT *FROM auths
WHERE id = 1;

SELECT *FROM auths
WHERE id = 4 OR id = 1;

SELECT *FROM auths
WHERE id IN (1, 4);

SELECT * FROM auths
WHERE id > 0 AND id < 4;
