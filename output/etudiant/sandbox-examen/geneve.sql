-- Données fictives. Importer une seule fois dans la base vide geneve_colis.
SET NAMES utf8mb4;
USE geneve_colis;

CREATE TABLE hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE towns (
    town_id INT PRIMARY KEY,
    town_name VARCHAR(50) NOT NULL UNIQUE,
    sector VARCHAR(30) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE routes (
    route_id INT PRIMARY KEY,
    hub_id INT NOT NULL,
    departure_date DATE NOT NULL,
    capacity_kg DECIMAL(6,2) NOT NULL CHECK (capacity_kg > 0),
    FOREIGN KEY (hub_id) REFERENCES hubs(hub_id)
) ENGINE=InnoDB;

CREATE TABLE parcels (
    parcel_id INT PRIMARY KEY,
    tracking_code VARCHAR(15) NOT NULL UNIQUE,
    route_id INT NOT NULL,
    town_id INT NOT NULL,
    weight_kg DECIMAL(6,2) NOT NULL CHECK (weight_kg > 0),
    fee_chf DECIMAL(6,2) NOT NULL CHECK (fee_chf >= 0),
    status ENUM('ready','loaded','delivered') NOT NULL,
    options_json JSON NOT NULL,
    FOREIGN KEY (route_id) REFERENCES routes(route_id),
    FOREIGN KEY (town_id) REFERENCES towns(town_id)
) ENGINE=InnoDB;

INSERT INTO hubs VALUES (1,'Vernier'),(2,'Carouge');

INSERT INTO towns VALUES
    (1,'Genève','Centre'), (2,'Meyrin','Rive droite'),
    (3,'Grand-Saconnex','Rive droite'), (4,'Lancy','Rive gauche'),
    (5,'Chêne-Bougeries','Rive gauche'), (6,'Versoix','Rive droite'),
    (7,'Thônex','Rive gauche');

INSERT INTO routes VALUES
    (101,1,'2026-12-07',80),(102,2,'2026-12-07',75),
    (103,1,'2026-12-08',80),(104,2,'2026-12-08',75),
    (105,1,'2026-12-09',80),(106,2,'2026-12-09',75),
    (107,1,'2026-12-10',80),(108,2,'2026-12-10',75),
    (109,1,'2026-12-11',40),(110,2,'2026-12-11',50),
    (111,1,'2026-12-11',50),(112,2,'2026-12-11',40);

INSERT INTO parcels
    (parcel_id, tracking_code, route_id, town_id, weight_kg, fee_chf, status, options_json)
VALUES
    (1, 'GE-001', 101, 1, 4.00, 12.00, 'delivered', '{"tags": []}'),
    (2, 'GE-002', 101, 2, 8.00, 16.00, 'delivered', '{"tags": ["fragile"]}'),
    (3, 'GE-003', 101, 3, 3.00, 11.00, 'delivered', '{"tags": []}'),
    (4, 'GE-004', 102, 4, 9.00, 16.00, 'delivered', '{"tags": []}'),
    (5, 'GE-005', 102, 5, 5.00, 12.00, 'delivered', '{"tags": ["signature"]}'),
    (6, 'GE-006', 103, 2, 12.00, 22.00, 'delivered', '{"tags": []}'),
    (7, 'GE-007', 103, 6, 3.00, 11.00, 'delivered', '{"tags": ["fragile"]}'),
    (8, 'GE-008', 103, 1, 8.00, 16.00, 'delivered', '{"tags": []}'),
    (9, 'GE-009', 104, 1, 6.00, 14.00, 'delivered', '{"tags": []}'),
    (10, 'GE-010', 104, 4, 7.00, 15.00, 'delivered', '{"tags": ["fragile", "signature"]}'),
    (11, 'GE-011', 104, 5, 2.00, 10.00, 'delivered', '{"tags": []}'),
    (12, 'GE-012', 104, 4, 4.00, 12.00, 'delivered', '{"tags": []}'),
    (13, 'GE-013', 105, 3, 4.00, 12.00, 'delivered', '{"tags": []}'),
    (14, 'GE-014', 105, 2, 2.50, 10.00, 'delivered', '{"tags": []}'),
    (15, 'GE-015', 106, 4, 5.00, 13.00, 'delivered', '{"tags": ["fragile"]}'),
    (16, 'GE-016', 106, 1, 8.50, 17.00, 'delivered', '{"tags": []}'),
    (17, 'GE-017', 107, 6, 2.00, 10.00, 'delivered', '{"tags": ["signature"]}'),
    (18, 'GE-018', 107, 2, 7.00, 15.00, 'delivered', '{"tags": []}'),
    (19, 'GE-019', 107, 3, 3.00, 11.00, 'delivered', '{"tags": []}'),
    (20, 'GE-020', 108, 1, 11.00, 20.00, 'delivered', '{"tags": ["fragile"]}'),
    (21, 'GE-021', 108, 5, 8.00, 16.00, 'delivered', '{"tags": []}'),
    (22, 'GE-022', 108, 4, 3.50, 12.00, 'delivered', '{"tags": []}'),
    (23, 'GE-023', 109, 2, 18.00, 28.00, 'loaded', '{"tags": ["fragile"]}'),
    (24, 'GE-024', 109, 6, 16.00, 26.00, 'ready', '{"tags": ["signature"]}'),
    (25, 'GE-025', 109, 3, 11.00, 20.00, 'ready', '{"tags": ["fragile", "signature"]}'),
    (26, 'GE-026', 110, 7, 20.00, 30.00, 'loaded', '{"tags": ["fragile"]}'),
    (27, 'GE-027', 110, 4, 15.00, 25.00, 'ready', '{"tags": []}'),
    (28, 'GE-028', 110, 5, 15.00, 25.00, 'ready', '{"tags": ["signature"]}'),
    (29, 'GE-029', 111, 2, 9.00, 17.00, 'loaded', '{"tags": []}'),
    (30, 'GE-030', 111, 1, 8.00, 16.00, 'ready', '{"tags": ["fragile"]}'),
    (31, 'GE-031', 111, 6, 4.00, 12.00, 'ready', '{"tags": []}');
