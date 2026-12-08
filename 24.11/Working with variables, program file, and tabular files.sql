SET @max_dep = (SELECT MAX(deposit) FROM rentals);
SELECT id, tool_id, deposit FROM rentals WHERE deposit = @max_dep;
SET @count_rentals = (SELECT COUNT(*) FROM rentals);
SELECT @count_rentals;

DROP TABLE IF EXISTS demo_tools;
CREATE TABLE demo_tools (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  category VARCHAR(50) NOT NULL,
  price_per_day INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO demo_tools (name, category, price_per_day) VALUES
('Молоток слесарный', 'ручной', 90),
('Отвертка набор', 'ручной', 60),
('Дрель ударная', 'электро', 330),
('Перфоратор', 'электро', 390),
('Пила циркулярная', 'электро', 330),
('Стремянка 3 м', 'высота', 120);

DROP TABLE IF EXISTS tools_stage;
CREATE TABLE tools_stage (
  name VARCHAR(100) NOT NULL,
  category VARCHAR(50) NOT NULL,
  price_per_day INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

WITH batch(name, category, price_per_day) AS (
  SELECT 'Стремянка 2 м', 'высота', 110
  UNION ALL
  SELECT 'Перфоратор SDS-Plus', 'электро', 420
  UNION ALL
  SELECT 'Стремянка 3 м', 'высота', 130
)
SELECT COUNT(*) AS n, MAX(price_per_day) AS top_price FROM batch;

DROP TEMPORARY TABLE IF EXISTS batch;
CREATE TEMPORARY TABLE batch (
  name VARCHAR(100),
  category VARCHAR(50),
  price_per_day INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO batch VALUES
('Стремянка 2 м', 'высота', 110),
('Перфоратор SDS-Plus', 'электро', 420),
('Стремянка 3 м', 'высота', 130);

SELECT COUNT(*) FROM batch;

UPDATE demo_tools
SET price_per_day = (SELECT b.price_per_day FROM batch b WHERE b.name = demo_tools.name)
WHERE EXISTS (SELECT 1 FROM batch b WHERE b.name = demo_tools.name);

SELECT name, price_per_day FROM demo_tools WHERE name = 'Стремянка 3 м';
SELECT COUNT(*) FROM batch WHERE price_per_day > 200;

WITH batch(name, category, price_per_day) AS (
  SELECT 'Стремянка 2 м', 'высота', 110
  UNION ALL
  SELECT 'Перфоратор SDS-Plus', 'электро', 420
  UNION ALL
  SELECT 'Стремянка 3 м', 'высота', 130
)
SELECT COUNT(*) FROM batch WHERE price_per_day > 200;

DELETE FROM tools_stage;

LOAD DATA LOCAL INFILE 'tools_batch.csv' INTO TABLE tools_stage
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM tools_stage;
SELECT * FROM tools_stage ORDER BY name;

INSERT INTO demo_tools (name, category, price_per_day)
SELECT s.name, s.category, s.price_per_day
FROM tools_stage s
WHERE NOT EXISTS (SELECT 1 FROM demo_tools d WHERE d.name = s.name);

SELECT COUNT(*) FROM demo_tools;
SELECT MAX(price_per_day) FROM demo_tools;

SET @top_price = (SELECT MAX(price_per_day) FROM demo_tools);
SELECT name, price_per_day FROM demo_tools WHERE price_per_day = @top_price;

SELECT name, category, price_per_day
INTO OUTFILE 'price_list.csv'
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
FROM (
  SELECT 0 AS ord, 'name' AS name, 'category' AS category, 'price_per_day' AS price_per_day
  UNION ALL
  SELECT 1 AS ord, name, category, price_per_day FROM demo_tools
) AS t
ORDER BY ord, category, name;
