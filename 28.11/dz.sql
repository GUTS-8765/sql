SELECT 'name, price_per_day'
FROM tools
ORDER BY 'price_per_day' DESC
LIMIT 3;

SELECT category, name, price_per_day
FROM tools
ORDER BY category ASC, price_per_day DESC;

SELECT name, price_per_day
FROM tools
ORDER BY price_per_day DESC
LIMIT 2 OFFSET 4;

SELECT id, tool_id, rent_date, return_date
FROM rentals
ORDER BY return_date ASC;

SELECT id, client_id, tool_id, deposit, rent_date, return_date
FROM rentals
ORDER BY deposit DESC, rent_date ASC;

SELECT name, price_per_day
FROM tools
WHERE price_per_day BETWEEN 60 AND 500
ORDER BY price_per_day;

SELECT *
FROM rentals
WHERE client_id IN (1, 2, 3);

SELECT *
FROM rentals
WHERE return_date IS NULL;

SELECT COUNT(*) AS cnt
FROM rentals
WHERE return_date IS NULL;

SELECT *
FROM rentals
WHERE (client_id = 1 OR client_id = 2) AND return_date IS NULL;

SELECT *
FROM rentals
WHERE (client_id = 1 OR client_id = 2) AND return_date IS NULL;

SELECT *
FROM rentals
WHERE rent_date BETWEEN '2026-11-01' AND '2026-11-30'
ORDER BY rent_date;

SELECT id, name, category, price_per_day
FROM tools
WHERE category IN ('Электроинструмент', 'Ручной инструмент')
ORDER BY category, name;

SELECT id, name
FROM clients
WHERE phone IS NULL;

SELECT name
FROM tools
WHERE name LIKE 'Дрел%';

SELECT name
FROM tools
WHERE name LIKE '%олоток%';

SELECT name FROM tools WHERE name LIKE '%Молоток%';
SELECT name FROM tools WHERE name LIKE '%молоток%';

SELECT id, name FROM clients WHERE name LIKE '%Петр%';
SELECT id, name FROM clients WHERE name LIKE '%Пётр%';

SELECT id, name FROM clients WHERE name LIKE 'Пет_р';

SELECT id, name, category
FROM tools
WHERE name LIKE '%дерев%' OR category LIKE '%дерев%'
ORDER BY name;

SELECT *
FROM rentals
WHERE tool_id = 5 OR client_id = 3;

SELECT *
FROM rentals
WHERE deposit >= 1000 AND rent_date < '2026-11-01';

SELECT id, name
FROM clients
WHERE name LIKE '%Петр%';   -- например, id = 2

SELECT *
FROM rentals
WHERE client_id = 2;

SELECT id, name
FROM tools
WHERE name LIKE '%Дрел%';

SELECT *
FROM rentals
WHERE tool_id = 5;

SELECT DISTINCT client_id
FROM rentals
ORDER BY client_id;

SELECT *
FROM rentals
WHERE (client_id = 1 OR client_id = 4)
  AND return_date IS NULL
  AND deposit >= 500;

SELECT category, name, price_per_day
FROM tools
ORDER BY category ASC, price_per_day DESC;

SELECT name, price_per_day
FROM tools
ORDER BY price_per_day DESC
LIMIT 3 OFFSET 3;

SELECT id, tool_id, rent_date, return_date
FROM rentals
ORDER BY return_date ASC;

SELECT name, price_per_day
FROM tools
WHERE price_per_day BETWEEN 100 AND 300
ORDER BY price_per_day;

SELECT *
FROM rentals
WHERE client_id IN (1, 2, 3);

SELECT id, name
FROM clients
WHERE phone IS NULL;

SELECT name FROM tools WHERE name LIKE '%Молоток%';
SELECT name FROM tools WHERE name LIKE '%молоток%';

SELECT id, name
FROM clients
WHERE name LIKE 'Пет_р';

SELECT *
FROM rentals
WHERE (client_id = 1 OR client_id = 4)
  AND return_date IS NULL
  AND deposit >= 500;

SELECT id, name FROM clients WHERE name LIKE '%Петр%';

SELECT *
FROM rentals
WHERE client_id = 2;
