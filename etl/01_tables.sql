-- Les identifiants sont fournis par les CSV de l'atelier.
CREATE SCHEMA IF NOT EXISTS atelier_csv;

CREATE TABLE IF NOT EXISTS atelier_csv.clients (
    id integer PRIMARY KEY,
    nom text NOT NULL CHECK (nom <> ''),
    email text NOT NULL UNIQUE CHECK (email <> ''),
    ville text
);

CREATE TABLE IF NOT EXISTS atelier_csv.pieces (
    id integer PRIMARY KEY,
    reference text NOT NULL UNIQUE CHECK (reference <> ''),
    nom text NOT NULL CHECK (nom <> ''),
    couleur text NOT NULL CHECK (couleur <> ''),
    prix numeric(8,2) NOT NULL CHECK (prix > 0),
    stock integer NOT NULL CHECK (stock >= 0)
);

CREATE TABLE IF NOT EXISTS atelier_csv.commandes (
    id integer PRIMARY KEY,
    client_id integer NOT NULL REFERENCES atelier_csv.clients(id),
    date_commande date NOT NULL,
    statut text NOT NULL CHECK (statut IN ('en_attente', 'payee', 'expediee', 'annulee'))
);

CREATE TABLE IF NOT EXISTS atelier_csv.lignes_commande (
    id integer PRIMARY KEY,
    commande_id integer NOT NULL REFERENCES atelier_csv.commandes(id),
    piece_id integer NOT NULL REFERENCES atelier_csv.pieces(id),
    quantite integer NOT NULL CHECK (quantite > 0),
    prix_unitaire numeric(8,2) NOT NULL CHECK (prix_unitaire > 0),
    UNIQUE (commande_id, piece_id)
);
