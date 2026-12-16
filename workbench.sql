-- Allocate a roll of ribbon
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.ribbons (id TEXT PRIMARY KEY, length_cm BIGINT, copies BIGINT);

INSERT INTO unishop.ribbons VALUES ('Hem', 80, 3), ('Belt', 120, 2), ('Bow', 30, 4);

SELECT id, length_cm * copies AS needed
FROM unishop.ribbons
ORDER BY id;

SELECT 700 - SUM(length_cm * copies) AS left_cm
FROM unishop.ribbons;
