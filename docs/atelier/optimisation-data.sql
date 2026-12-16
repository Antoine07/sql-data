-- Corrigé du chapitre 11 : comparer avec les tables construites dans Adminer.
-- Pour exécuter le corrigé complet, utiliser une copie du jeu initial sans ces tables lab_*.
USE lego_course;

-- 1. Étoile : créer les trois dimensions, puis la table de faits.
CREATE TABLE lab_day (
    sale_date DATE PRIMARY KEY,
    month_start DATE NOT NULL
);
CREATE TABLE lab_piece_star (
    piece_id INT PRIMARY KEY,
    reference VARCHAR(30) NOT NULL,
    color VARCHAR(50) NOT NULL
);
CREATE TABLE lab_customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(80)
);
CREATE TABLE lab_sales (
    line_id INT PRIMARY KEY,
    sale_date DATE NOT NULL,
    piece_id INT NOT NULL,
    customer_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (sale_date) REFERENCES lab_day(sale_date),
    FOREIGN KEY (piece_id) REFERENCES lab_piece_star(piece_id),
    FOREIGN KEY (customer_id) REFERENCES lab_customer(customer_id)
);

START TRANSACTION;
INSERT INTO lab_day (sale_date, month_start)
SELECT DISTINCT order_date, DATE_SUB(order_date, INTERVAL (DAYOFMONTH(order_date) - 1) DAY)
FROM orders;
INSERT INTO lab_piece_star (piece_id, reference, color)
SELECT id, reference, color FROM pieces;
INSERT INTO lab_customer (customer_id, name, city)
SELECT id, name, city FROM customers;
INSERT INTO lab_sales (line_id, sale_date, piece_id, customer_id, quantity, unit_price)
SELECT i.id, o.order_date, i.piece_id, o.customer_id, i.quantity, i.unit_price
FROM orders AS o
JOIN order_items AS i ON i.order_id = o.id
WHERE o.status IN ('paid', 'shipped');
COMMIT;

-- Sur le jeu initial : 4 lignes, 24 unités, 52 euros.
SELECT COUNT(*) AS nb_lignes, SUM(quantity) AS unites, SUM(quantity * unit_price) AS ca
FROM lab_sales;

-- 2. Rapports sur avril 2026 : 52 euros dans chaque rapport.
SELECT color,
       SUM(quantity * unit_price) AS ca
FROM lab_sales
JOIN lab_day USING (sale_date)
JOIN lab_piece_star USING (piece_id)
WHERE month_start = '2026-04-01'
GROUP BY color
ORDER BY ca DESC;

SELECT city,
       SUM(quantity * unit_price) AS ca
FROM lab_sales
JOIN lab_day USING (sale_date)
JOIN lab_customer USING (customer_id)
WHERE month_start = '2026-04-01'
GROUP BY city
ORDER BY ca DESC;
