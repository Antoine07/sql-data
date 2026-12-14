CREATE TABLE clients (
    id integer AUTO_INCREMENT PRIMARY KEY,
    nom varchar(100) NOT NULL,
    email varchar(150) NOT NULL UNIQUE,
    ville varchar(80)
);
CREATE TABLE pieces (
    id integer AUTO_INCREMENT PRIMARY KEY,
    reference varchar(30) NOT NULL UNIQUE,
    nom varchar(100) NOT NULL,
    couleur varchar(50) NOT NULL,
    prix numeric(8,2) NOT NULL CONSTRAINT ck_prix CHECK (prix > 0),
    stock integer NOT NULL DEFAULT 0 CONSTRAINT ck_stock CHECK (stock >= 0)
);
CREATE TABLE commandes (
    id integer AUTO_INCREMENT PRIMARY KEY,
    client_id integer NOT NULL,
    FOREIGN KEY (client_id) REFERENCES clients(id),
    date_commande date NOT NULL DEFAULT (CURRENT_DATE),
    statut varchar(16) NOT NULL DEFAULT 'en_attente'
        CONSTRAINT ck_statut CHECK (statut IN ('en_attente','payee','expediee','annulee'))
);
CREATE TABLE lignes_commande (
    id integer AUTO_INCREMENT PRIMARY KEY,
    commande_id integer NOT NULL,
    FOREIGN KEY (commande_id) REFERENCES commandes(id) ON DELETE CASCADE,
    piece_id integer NOT NULL,
    FOREIGN KEY (piece_id) REFERENCES pieces(id) ON DELETE RESTRICT,
    quantite integer NOT NULL CONSTRAINT ck_quantite CHECK (quantite > 0),
    prix_unitaire numeric(8,2) NOT NULL CONSTRAINT ck_prix_historique CHECK (prix_unitaire > 0),
    CONSTRAINT uq_commande_piece UNIQUE (commande_id, piece_id)
);
