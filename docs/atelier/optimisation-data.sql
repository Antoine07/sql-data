-- Atelier du chapitre 11. Exécuter dans une même session du client MySQL.
-- Rejouer le script remet les tables temporaires du chapitre à leur état initial.
USE lego_course;
DROP TEMPORARY TABLE IF EXISTS lab_sales, lab_day, lab_piece_star,
    lab_piece_snow, lab_color, lab_orders;

-- Une ligne de fait par ligne de commande payée ou expédiée.
CREATE TEMPORARY TABLE lab_sales (
    line_id INT PRIMARY KEY,
    sale_date DATE NOT NULL,
    piece_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(8,2) NOT NULL
);
INSERT INTO lab_sales
SELECT i.id, o.order_date, i.piece_id, i.quantity, i.unit_price
FROM orders AS o
JOIN order_items AS i ON i.order_id = o.id
WHERE o.status IN ('paid', 'shipped');

CREATE TEMPORARY TABLE lab_day (
    sale_date DATE PRIMARY KEY,
    month_start DATE NOT NULL
);
INSERT INTO lab_day
SELECT DISTINCT sale_date, DATE_SUB(sale_date, INTERVAL (DAYOFMONTH(sale_date) - 1) DAY)
FROM lab_sales;

CREATE TEMPORARY TABLE lab_piece_star (
    piece_id INT PRIMARY KEY,
    reference VARCHAR(30) NOT NULL,
    color VARCHAR(50) NOT NULL
);
INSERT INTO lab_piece_star SELECT id, reference, color FROM pieces;

-- Dans cet instantané, le plus petit identifiant de pièce de chaque couleur
-- fournit une clé distincte pour cette couleur.
CREATE TEMPORARY TABLE lab_color (
    color_id INT PRIMARY KEY,
    color VARCHAR(50) NOT NULL UNIQUE
);
INSERT INTO lab_color SELECT MIN(id), color FROM pieces GROUP BY color;
CREATE TEMPORARY TABLE lab_piece_snow (
    piece_id INT PRIMARY KEY,
    reference VARCHAR(30) NOT NULL,
    color_id INT NOT NULL
);
INSERT INTO lab_piece_snow
SELECT p.id, p.reference, c.color_id
FROM pieces AS p JOIN lab_color AS c ON c.color = p.color;

-- 10 000 observations synthétiques, distinctes des ventes du magasin.
CREATE TEMPORARY TABLE lab_orders (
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
FROM numbers;
