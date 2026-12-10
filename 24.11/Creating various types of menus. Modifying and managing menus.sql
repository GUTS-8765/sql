CREATE VIEW v_price AS
SELECT name, price_per_day FROM tools;

CREATE VIEW v_open AS
SELECT id, client_id, tool_id, rent_date, deposit
FROM rentals
WHERE return_date IS NULL;

CREATE VIEW v_rentals_full AS
SELECT r.id, c.name AS client, t.name AS tool,
       r.rent_date, r.return_date, r.deposit
FROM rentals r
JOIN clients c ON r.client_id = c.id
JOIN tools t   ON r.tool_id = t.id;

CREATE VIEW v_client_deposits AS
SELECT c.name, COUNT(r.id) AS rentals_cnt,
       SUM(r.deposit) AS deposits_total
FROM clients c
LEFT JOIN rentals r ON r.client_id = c.id
GROUP BY c.id, c.name;

CREATE VIEW v_open_full AS
SELECT * FROM v_rentals_full
WHERE return_date IS NULL;

SELECT name, price_per_day FROM v_price
ORDER BY price_per_day DESC;

SELECT * FROM v_open;

SELECT * FROM v_rentals_full;

SELECT * FROM v_client_deposits;

SELECT client, tool, rent_date FROM v_open_full;

SELECT name, price_per_day FROM v_price
WHERE price_per_day >= 120;

SELECT client, tool, rent_date FROM v_open_full
ORDER BY rent_date;

INSERT INTO rentals
VALUES (6, 3, 3, '2026-11-10', NULL, 300);

SELECT id, tool_id, deposit FROM v_open;

DROP VIEW v_price;

CREATE VIEW v_price AS
SELECT name, price_per_day, category FROM tools;

SELECT * FROM v_price;

DROP VIEW IF EXISTS v_open_full;

SELECT name, type FROM sqlite_master WHERE type = 'view';
