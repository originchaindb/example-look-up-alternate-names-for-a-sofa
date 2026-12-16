-- Look up alternate names for a sofa
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.furniture (id TEXT PRIMARY KEY, body TEXT);

INSERT INTO unishop.furniture VALUES ('A', 'blue sofa'), ('B', 'red couch'), ('C', 'side table');

SELECT id
FROM unishop.furniture
WHERE body LIKE '%sofa%';

SELECT id, body
FROM unishop.furniture
WHERE body LIKE '%sofa%' OR body LIKE '%couch%'
ORDER BY id;
