-- Les identifiants sont fournis par les CSV de l'atelier.
CREATE DATABASE IF NOT EXISTS atelier_csv;
GRANT ALL PRIVILEGES ON atelier_csv.* TO 'atelier'@'%';

CREATE TABLE IF NOT EXISTS atelier_csv.clients (
    id integer PRIMARY KEY,
    nom varchar(150) NOT NULL CHECK (nom <> ''),
    email varchar(150) NOT NULL UNIQUE CHECK (email <> ''),
    ville varchar(150)
);

CREATE TABLE IF NOT EXISTS atelier_csv.pieces (
    id integer PRIMARY KEY,
    reference varchar(150) NOT NULL UNIQUE CHECK (reference <> ''),
    nom varchar(150) NOT NULL CHECK (nom <> ''),
    couleur varchar(150) NOT NULL CHECK (couleur <> ''),
    prix numeric(8,2) NOT NULL CHECK (prix > 0),
    stock integer NOT NULL CHECK (stock >= 0)
);

CREATE TABLE IF NOT EXISTS atelier_csv.commandes (
    id integer PRIMARY KEY,
    client_id integer NOT NULL,
    FOREIGN KEY (client_id) REFERENCES atelier_csv.clients(id),
    date_commande date NOT NULL,
    statut varchar(150) NOT NULL CHECK (statut IN ('en_attente', 'payee', 'expediee', 'annulee'))
);

CREATE TABLE IF NOT EXISTS atelier_csv.lignes_commande (
    id integer PRIMARY KEY,
    commande_id integer NOT NULL,
    FOREIGN KEY (commande_id) REFERENCES atelier_csv.commandes(id),
    piece_id integer NOT NULL,
    FOREIGN KEY (piece_id) REFERENCES atelier_csv.pieces(id),
    quantite integer NOT NULL CHECK (quantite > 0),
    prix_unitaire numeric(8,2) NOT NULL CHECK (prix_unitaire > 0),
    UNIQUE (commande_id, piece_id)
);
