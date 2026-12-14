-- Initialisation Docker 01 : schéma du cours, MySQL 8.0.16+ / InnoDB.
-- Exécution sur une instance neuve. MYSQL_DATABASE=lego_course recommandé.
SET NAMES utf8mb4;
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

