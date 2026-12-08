CREATE TABLE clients (
  id      INTEGER PRIMARY KEY,
  name    TEXT NOT NULL,
  phone   TEXT
);

CREATE TABLE tools (
  id            INTEGER PRIMARY KEY,
  name          TEXT NOT NULL UNIQUE,
  category      TEXT NOT NULL,
  price_per_day REAL NOT NULL
);

CREATE TABLE rentals (
  id          INTEGER PRIMARY KEY,
  client_id   INTEGER NOT NULL REFERENCES clients(id),
  tool_id     INTEGER NOT NULL REFERENCES tools(id),
  rent_date   TEXT NOT NULL,
  return_date TEXT,
  deposit     REAL NOT NULL
);

INSERT INTO clients (id, name, phone) VALUES
  (1, 'Иванов Пётр',   '+7 912 000-11-22'),
  (2, 'Смирнова Анна', NULL),
  (3, 'Кузнецов Пётр', '+7 913 111-22-33'),
  (4, 'Орлова Мария',  '+7 914 222-33-44'),
  (5, 'Волков Игорь',  NULL);

INSERT INTO tools (id, name, category, price_per_day) VALUES
  (1, 'Дрель ударная',    'Электроинструмент', 350),
  (2, 'Шуруповёрт',       'Электроинструмент', 280),
  (3, 'Перфоратор',       'Электроинструмент', 420),
  (4, 'Молоток',          'Ручной инструмент', 90),
  (5, 'Стамеска',         'Ручной инструмент', 60),
  (6, 'Рубанок',          'Ручной инструмент', 120),
  (7, 'Уровень лазерный', 'Измерение', 240),
  (8, 'Рулетка',          'Измерение', 40);

INSERT INTO rentals (id, client_id, tool_id, rent_date, return_date, deposit) VALUES
  (1, 1, 1, '2026-10-05', '2026-10-09', 1000),
  (2, 2, 4, '2026-10-12', '2026-10-14', 300),
  (3, 3, 3, '2026-10-18', '2026-10-25', 1200),
  (4, 1, 6, '2026-10-20', '2026-10-27', 400),
  (5, 4, 2, '2026-11-02', NULL,         800),
  (6, 5, 7, '2026-11-05', NULL,         600),
  (7, 2, 8, '2026-11-08', '2026-11-10', 150),
  (8, 3, 1, '2026-11-12', NULL,         1000);

INSERT INTO clients (id, name, phone) VALUES
  (6, 'Фёдорова Ольга', '+7 915 333-44-55'),
  (7, 'Морозов Данил',  NULL),
  (8, 'Николаева Вера', '+7 916 444-55-66');

SELECT COUNT(*) FROM clients;
SELECT id, name FROM clients ORDER BY id DESC LIMIT 3;

INSERT INTO clients (id, name) VALUES (9, 'Тестов Тест', '+7 900 000-00-00');

SELECT COUNT(*) FROM clients;

SELECT COUNT(*), SUM(deposit) FROM rentals;

INSERT INTO rentals (id, client_id, tool_id, rent_date, return_date, deposit) VALUES
  (9,  1, 5, '2026-11-15', NULL,         200),
  (10, 2, 3, '2026-11-16', '2026-11-18', 1200),
  (11, 4, 7, '2026-11-20', NULL,         600),
  (12, 5, 8, '2026-11-22', '2026-11-23', 150);

SELECT COUNT(*), SUM(deposit) FROM rentals;

CREATE TABLE rentals_archive (
  id          INTEGER PRIMARY KEY,
  client_id   INTEGER NOT NULL,
  tool_id     INTEGER NOT NULL,
  rent_date   TEXT NOT NULL,
  return_date TEXT,
  deposit     REAL NOT NULL
);

INSERT INTO rentals_archive (id, client_id, tool_id, rent_date, return_date, deposit)
SELECT id, client_id, tool_id, rent_date, return_date, deposit
FROM rentals
WHERE return_date IS NOT NULL AND rent_date < '2026-11-01';

SELECT COUNT(*), SUM(deposit) FROM rentals_archive;

DELETE FROM rentals
WHERE return_date IS NOT NULL AND rent_date < '2026-11-01';

SELECT COUNT(*), SUM(deposit) FROM rentals;

SELECT (SELECT SUM(deposit) FROM rentals)
     + (SELECT SUM(deposit) FROM rentals_archive);

SELECT COUNT(*) FROM rentals
WHERE return_date IS NOT NULL AND rent_date >= '2026-11-01';

INSERT INTO tools (id, name, category, price_per_day)
  SELECT 9,  'Степлер строительный', 'Ручной инструмент', 110
  UNION ALL
  SELECT 10, 'Тестер напряжения',     'Электроинструмент', 150;

SELECT COUNT(*) FROM tools;

CREATE TEMP TABLE stage_tools (
  s_id          INTEGER PRIMARY KEY,
  t_id          INTEGER NOT NULL,
  name          TEXT NOT NULL,
  category      TEXT NOT NULL,
  price_per_day REAL NOT NULL
);

INSERT INTO stage_tools (s_id, t_id, name, category, price_per_day) VALUES
  (1, 11, 'Ключ разводной', 'Ручной инструмент', 70),
  (2, 12, 'Ключ разводной', 'Ручной инструмент', 70),
  (3, 13, 'Генератор',      'Электроинструмент', 900),
  (4, 14, 'Лобзик',         'Электроинструмент', 310),
  (5, 15, 'Перфоратор',     'Электроинструмент', 420),
  (6, 16, 'Теодолит',       'Измерение', 500);

SELECT COUNT(*), COUNT(DISTINCT name) FROM stage_tools;

SELECT name, COUNT(*) AS n FROM stage_tools
GROUP BY name HAVING COUNT(*) > 1;

INSERT INTO tools (id, name, category, price_per_day)
SELECT t_id, name, category, price_per_day
FROM stage_tools
WHERE name NOT IN (SELECT name FROM tools);

SELECT COUNT(*) FROM tools;

DELETE FROM stage_tools WHERE s_id = 2;

SELECT t_id, name, category, price_per_day
FROM stage_tools
WHERE name NOT IN (SELECT name FROM tools);

INSERT INTO tools (id, name, category, price_per_day)
SELECT t_id, name, category, price_per_day
FROM stage_tools
WHERE name NOT IN (SELECT name FROM tools);

SELECT COUNT(*) FROM tools;
SELECT id, name FROM tools WHERE id > 10 ORDER BY id;

CREATE TABLE tools_import (
  id            INTEGER PRIMARY KEY,
  name          TEXT NOT NULL,
  category      TEXT NOT NULL,
  price_per_day REAL NOT NULL
);

.headers on
.mode csv
.once tools.csv
SELECT id, name, category, price_per_day FROM tools ORDER BY id;

.import --csv --skip 1 tools.csv tools_import

SELECT COUNT(*) FROM tools_import;
SELECT COUNT(*), SUM(price_per_day) FROM tools;
SELECT COUNT(*), SUM(price_per_day) FROM tools_import;
SELECT id, name, price_per_day, typeof(price_per_day)
FROM tools_import LIMIT 3;

.import --csv tools.csv tools_import

SELECT COUNT(*) FROM tools_import;

CREATE TABLE tools_import_t (id TEXT, name TEXT, category TEXT, price_per_day TEXT);

.import --csv tools.csv tools_import_t

SELECT COUNT(*) FROM tools_import_t;
SELECT id, name, price_per_day, typeof(price_per_day)
FROM tools_import_t LIMIT 2;
SELECT SUM(price_per_day) FROM tools_import_t;
DELETE FROM tools_import_t WHERE id = 'id';
SELECT COUNT(*) FROM tools_import_t;
SELECT SUM(price_per_day) FROM tools_import_t;

SELECT COUNT(*), SUM(deposit), AVG(deposit), MIN(deposit), MAX(deposit)
FROM rentals;

SELECT (SELECT COUNT(*) FROM rentals)
     + (SELECT COUNT(*) FROM rentals_archive)    AS rows_total,
       (SELECT SUM(deposit) FROM rentals)
     + (SELECT SUM(deposit) FROM rentals_archive) AS deposit_total;

SELECT (SELECT COUNT(*) FROM tools)              AS src_rows,
       (SELECT SUM(price_per_day) FROM tools)     AS src_sum,
       (SELECT COUNT(*) FROM tools_import)        AS dst_rows,
       (SELECT SUM(price_per_day) FROM tools_import) AS dst_sum;

SELECT COUNT(*) AS vsego, COUNT(phone) AS s_telefonom FROM clients;

SELECT category,
       COUNT(*) AS positions,
       ROUND(AVG(price_per_day), 2) AS avg_price,
       MIN(price_per_day) AS min_price,
       MAX(price_per_day) AS max_price
FROM tools
GROUP BY category
ORDER BY category;

SELECT client_id,
       COUNT(*) AS rentals_count,
       SUM(deposit) AS deposit_sum
FROM rentals
GROUP BY client_id
ORDER BY client_id;
