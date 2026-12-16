-- Chapitre 11, cartes 3 et 4. Importer ce fichier dans Adminer.
USE lego_course;

-- 10 000 observations synthétiques, distinctes des ventes du magasin.
CREATE TABLE IF NOT EXISTS lab_orders (
    id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    status VARCHAR(16) NOT NULL
) ENGINE=InnoDB;
INSERT INTO lab_orders (id, order_date, status)
WITH digits (d) AS (
    SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9
), numbers (n) AS (
    SELECT a.d + 10*b.d + 100*c.d + 1000*e.d
    FROM digits AS a CROSS JOIN digits AS b
    CROSS JOIN digits AS c CROSS JOIN digits AS e
)
SELECT n + 1, DATE_ADD('2026-01-01', INTERVAL MOD(n,100) DAY),
       CASE WHEN MOD(n,10) = 0 THEN 'paid' ELSE 'pending' END
FROM numbers
WHERE NOT EXISTS (SELECT 1 FROM lab_orders WHERE id = n + 1);
