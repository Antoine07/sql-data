-- ATTENTION : RÉINITIALISATION DESTRUCTIVE DE LA BASE LEGO_COURSE.
-- Toutes les données et tous les objets de cette base seront supprimés.
-- Exclusivement sur la base de formation personnelle et jetable.
-- Sauvegarder tout travail à conserver ; fermer les autres connexions.
-- Nécessite les droits DROP DATABASE et CREATE DATABASE.
-- Exécuter dans une nouvelle connexion sans transaction ouverte.
DROP DATABASE IF EXISTS lego_course;

-- MySQL 8.0.16+. À exécuter une fois dans une base de formation neuve.
-- Le compte doit pouvoir créer la base lego_course (ou la faire créer en amont).
CREATE DATABASE IF NOT EXISTS lego_course CHARACTER SET utf8mb4;
USE lego_course;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    city VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE pieces (
    id INT PRIMARY KEY AUTO_INCREMENT,
    reference VARCHAR(30) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    color VARCHAR(50) NOT NULL,
    price DECIMAL(8,2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0)
) ENGINE=InnoDB;

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    status VARCHAR(16) NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'paid', 'shipped', 'cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
) ENGINE=InnoDB;

CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    piece_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(8,2) NOT NULL CHECK (unit_price > 0),
    UNIQUE (order_id, piece_id),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (piece_id) REFERENCES pieces(id)
) ENGINE=InnoDB;

CREATE TABLE piece_documents (
    piece_id INT PRIMARY KEY,
    properties JSON NOT NULL,
    FOREIGN KEY (piece_id) REFERENCES pieces(id)
) ENGINE=InnoDB;

START TRANSACTION;
INSERT INTO customers (id, name, email, city) VALUES
    (1, 'Alice', 'alice@example.com', 'Lyon'),
    (2, 'Paul', 'paul@example.org', 'Paris'),
    (3, 'Marie', 'marie@example.com', 'Lyon'),
    (8, 'Lina', 'lina@example.com', 'Nantes');
INSERT INTO pieces (id, reference, name, color, price, stock) VALUES
    (10, 'BR-001', 'Brique 2 × 4', 'red', 2.40, 100),
    (12, 'PL-012', 'Plaque', 'green', 1.50, 8),
    (17, 'AX-017', 'Axe', 'gray', 1.50, 12),
    (21, 'BR-021', 'Brique 1 × 1', 'red', 0.50, 0),
    (30, 'WH-030', 'Roue', 'black', 6.00, 4),
    (41, 'PL-041', 'Tuile', 'blue', 0.80, 20);
INSERT INTO orders (id, customer_id, order_date, status) VALUES
    (101, 1, '2026-04-03', 'paid'), (104, 1, '2026-04-05', 'shipped'),
    (105, 2, '2026-04-06', 'paid'), (106, 1, '2026-04-07', 'pending'),
    (205, 8, '2026-04-08', 'cancelled');
INSERT INTO order_items (id, order_id, piece_id, quantity, unit_price) VALUES
    (501, 101, 10, 3, 2.00), (502, 101, 30, 2, 5.00),
    (503, 104, 10, 15, 2.00), (504, 105, 12, 4, 1.50),
    (812, 205, 17, 1, 1.50);
INSERT INTO piece_documents (piece_id, properties) VALUES
    (10, JSON_OBJECT('type', 'brick', 'color', 'red', 'studs', 8,
                     'tags', JSON_ARRAY('classic', 'building'))),
    (21, JSON_OBJECT('type', 'brick', 'color', 'red', 'studs', 1,
                     'tags', JSON_ARRAY('building'))),
    (30, JSON_OBJECT('type', 'wheel', 'color', 'black', 'diameter_mm', 24,
                     'tags', JSON_ARRAY('vehicle')));
COMMIT;
