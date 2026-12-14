# **MySQL – Exercices progressifs : Lego Store**

Les exercices respectent le schéma `schema.sql` communiqué, les quatre tables `customers`, `parts`, `orders`, `order_items` et la progression du cours sur deux jours.

Chaque chapitre comporte trois exercices : facile, intermédiaire et difficile, accompagnés de leur correction.

# **Jour 1 – SQL relationnel**

## **Chapitre 1 – Modèle relationnel, clés et contraintes**

### **Exercice 1 – Facile**

**Énoncé :** Insérer un client nommé Paul Martin, habitant à Lyon, avec l'adresse électronique `paul@example.com`. Afficher ensuite les clients habitant à Lyon.

**Correction :**

```
INSERT INTO customers (nom, email, ville)
VALUES ('Paul Martin', 'paul@example.com', 'Lyon');

SELECT *
FROM customers
WHERE ville = 'Lyon';
```

### **Exercice 2 – Intermédiaire**

**Énoncé :** Insérer une brique Lego rouge de référence `BR-001`, au prix de 0,50 €, avec un stock de 100 unités. Essayer ensuite de lui attribuer un stock négatif. Identifier la contrainte qui empêche cette modification.

**Correction :**

```
INSERT INTO parts (
    reference, nom, couleur, prix, stock
)
VALUES (
    'BR-001', 'Brique 2x4', 'rouge', 0.50, 100
);

UPDATE parts
SET stock = -10
WHERE reference = 'BR-001';
```

La modification est refusée par la contrainte :

```
CONSTRAINT ck_stock CHECK (stock >= 0)
```

### **Exercice 3 – Difficile**

**Énoncé :** Créer une commande pour le client Paul Martin, contenant cinq briques de référence `BR-001`. Utiliser le prix actuel de la pièce comme prix historique de vente. Essayer ensuite d'ajouter une deuxième fois cette même pièce à la commande. Identifier la contrainte violée.

**Correction :**

```
INSERT INTO orders (client_id)
SELECT id
FROM customers
WHERE email = 'paul@example.com';

SET @commande_id = LAST_INSERT_ID();

INSERT INTO order_items (
    commande_id, piece_id,
    quantite, prix_unitaire
)
SELECT @commande_id, id, 5, prix
FROM parts
WHERE reference = 'BR-001';
```

Tentative d'insertion d'un doublon :

```
INSERT INTO order_items (
    commande_id, piece_id,
    quantite, prix_unitaire
)
SELECT @commande_id, id, 2, prix
FROM parts
WHERE reference = 'BR-001';
```

L'insertion est refusée par la contrainte :

```
CONSTRAINT uq_commande_piece
UNIQUE (commande_id, piece_id)
```

## **Chapitre 2 – Fonctions et agrégations**

### **Exercice 1 – Facile**

**Énoncé :** Afficher le nombre de références de pièces, leur prix moyen, leur prix minimal et leur prix maximal.

**Correction :**

```
SELECT
    COUNT(*) AS nb_references,
    ROUND(AVG(prix), 2) AS prix_moyen,
    MIN(prix) AS prix_min,
    MAX(prix) AS prix_max
FROM parts;
```

### **Exercice 2 – Intermédiaire**

**Énoncé :** Pour chaque couleur de pièce Lego, afficher le nombre de références, la quantité totale en stock et la valeur financière du stock.

**Correction :**

```
SELECT
    couleur,
    COUNT(*) AS nb_references,
    SUM(stock) AS stock_total,
    SUM(stock * prix) AS valeur_stock
FROM parts
GROUP BY couleur;
```

### **Exercice 3 – Difficile**

**Énoncé :** Afficher les couleurs possédant au moins trois références différentes et dont la valeur totale du stock dépasse 100 €. Trier les résultats par valeur décroissante.

**Correction :**

```
SELECT
    couleur,
    COUNT(*) AS nb_references,
    SUM(stock * prix) AS valeur_stock
FROM parts
GROUP BY couleur
HAVING COUNT(*) >= 3
   AND SUM(stock * prix) > 100
ORDER BY valeur_stock DESC;
```

## **Chapitre 3 – Jointures internes et externes**

### **Exercice 1 – Facile**

**Énoncé :** Afficher le numéro de chaque commande, sa date, son statut et le nom du client associé.

**Correction :**

```
SELECT
    o.id,
    o.date_commande,
    o.statut,
    c.nom
FROM orders AS o
INNER JOIN customers AS c
    ON o.client_id = c.id;
```

### **Exercice 2 – Intermédiaire**

**Énoncé :** Afficher tous les clients et le nombre de commandes passées par chacun, y compris les clients n'ayant jamais passé de commande.

**Correction :**

```
SELECT
    c.id,
    c.nom,
    COUNT(o.id) AS nb_commandes
FROM customers AS c
LEFT JOIN orders AS o
    ON c.id = o.client_id
GROUP BY c.id, c.nom;
```

### **Exercice 3 – Difficile**

**Énoncé :** Afficher toutes les pièces Lego, leur quantité totale vendue et le chiffre d'affaires associé. Prendre uniquement en compte les commandes payées ou expédiées. Conserver les pièces jamais vendues.

**Correction :**

```
SELECT
    p.id,
    p.nom,
    COALESCE(SUM(
        CASE
            WHEN o.statut IN ('payee', 'expediee')
            THEN oi.quantite
            ELSE 0
        END
    ), 0) AS quantite_vendue,
    COALESCE(SUM(
        CASE
            WHEN o.statut IN ('payee', 'expediee')
            THEN oi.quantite * oi.prix_unitaire
            ELSE 0
        END
    ), 0) AS chiffre_affaires
FROM parts AS p
LEFT JOIN order_items AS oi
    ON p.id = oi.piece_id
LEFT JOIN orders AS o
    ON oi.commande_id = o.id
GROUP BY p.id, p.nom
ORDER BY chiffre_affaires DESC;
```

## **Chapitre 4 – CTE, UNION ALL et CTE récursives**

### **Exercice 1 – Facile**

**Énoncé :** Créer une CTE contenant les pièces dont le stock est inférieur à 20 unités. Afficher ensuite uniquement les pièces rouges de cette sélection.

**Correction :**

```
WITH stock_faible AS (
    SELECT *
    FROM parts
    WHERE stock < 20
)
SELECT *
FROM stock_faible
WHERE couleur = 'rouge';
```

### **Exercice 2 – Intermédiaire**

**Énoncé :** Construire un tableau de synthèse contenant deux lignes : le nombre total de clients et le nombre total de références de pièces. Utiliser une CTE et `UNION ALL`.

**Correction :**

```
WITH indicateurs AS (
    SELECT
        'Clients' AS indicateur,
        COUNT(*) AS total
    FROM customers

    UNION ALL

    SELECT
        'References',
        COUNT(*)
    FROM parts
)
SELECT *
FROM indicateurs;
```

### **Exercice 3 – Difficile**

**Énoncé :** Générer les dix premières dates de décembre 2026 à l'aide d'une CTE récursive. Afficher le nombre de commandes passées chaque jour, y compris les jours sans commande.

**Correction :**

```
WITH RECURSIVE calendrier AS (
    SELECT CAST('2026-12-01' AS DATE) AS jour

    UNION ALL

    SELECT jour + INTERVAL 1 DAY
    FROM calendrier
    WHERE jour < '2026-12-10'
)
SELECT
    c.jour,
    COUNT(o.id) AS nb_commandes
FROM calendrier AS c
LEFT JOIN orders AS o
    ON c.jour = o.date_commande
GROUP BY c.jour
ORDER BY c.jour;
```

## **Chapitre 5 – Vues**

### **Exercice 1 – Facile**

**Énoncé :** Créer une vue contenant les pièces disponibles en stock. Interroger ensuite cette vue pour afficher les pièces rouges.

**Correction :**

```
CREATE VIEW v_pieces_disponibles AS
SELECT *
FROM parts
WHERE stock > 0;
```

```
SELECT *
FROM v_pieces_disponibles
WHERE couleur = 'rouge';
```

### **Exercice 2 – Intermédiaire**

**Énoncé :** Créer une vue affichant le numéro de chaque commande, son statut et son montant total calculé à partir du prix historique de vente.

**Correction :**

```
CREATE VIEW v_montants_commandes AS
SELECT
    o.id AS commande_id,
    o.client_id,
    o.statut,
    COALESCE(
        SUM(oi.quantite * oi.prix_unitaire), 0
    ) AS montant
FROM orders AS o
LEFT JOIN order_items AS oi
    ON o.id = oi.commande_id
GROUP BY o.id, o.client_id, o.statut;
```

### **Exercice 3 – Difficile**

**Énoncé :** Utiliser la vue précédente pour créer une nouvelle vue présentant le bilan commercial de chaque client : nombre de commandes payées ou expédiées, montant total dépensé et panier moyen. Inclure les clients sans achat.

**Correction :**

```
CREATE VIEW v_bilan_clients AS
SELECT
    c.id,
    c.nom,
    COUNT(v.commande_id) AS nb_commandes,
    COALESCE(SUM(v.montant), 0) AS total,
    COALESCE(AVG(v.montant), 0) AS panier_moyen
FROM customers AS c
LEFT JOIN v_montants_commandes AS v
    ON c.id = v.client_id
    AND v.statut IN ('payee', 'expediee')
GROUP BY c.id, c.nom;
```

# **Jour 2 – Programmation SQL et données semi-structurées**

## **Chapitre 6 – Procédures stockées**

### **Exercice 1 – Facile**

**Énoncé :** Créer une procédure recevant une couleur en paramètre et affichant toutes les pièces Lego de cette couleur.

**Correction :**

```
DELIMITER //

CREATE PROCEDURE rechercher_couleur(
    IN p_couleur VARCHAR(50)
)
BEGIN
    SELECT *
    FROM parts
    WHERE couleur = p_couleur;
END //

DELIMITER ;
```

```
CALL rechercher_couleur('rouge');
```

### **Exercice 2 – Intermédiaire**

**Énoncé :** Créer une procédure recevant l'identifiant d'une commande en paramètre `IN` et retournant son montant total dans un paramètre `OUT`.

**Correction :**

```
DELIMITER //

CREATE PROCEDURE montant_commande(
    IN p_commande_id INT,
    OUT p_montant DECIMAL(20,2)
)
BEGIN
    SELECT COALESCE(
        SUM(quantite * prix_unitaire), 0
    )
    INTO p_montant
    FROM order_items
    WHERE commande_id = p_commande_id;
END //

DELIMITER ;
```

```
CALL montant_commande(1, @montant);

SELECT @montant;
```

### **Exercice 3 – Difficile**

**Énoncé :** Créer une procédure permettant d'ajouter une quantité au stock d'une pièce à partir de sa référence. La procédure doit déclencher une erreur si la quantité est négative, nulle ou si la référence n'existe pas.

**Correction :**

```
DELIMITER //

CREATE PROCEDURE ajouter_stock(
    IN p_reference VARCHAR(30),
    IN p_quantite INT
)
BEGIN
    IF p_quantite IS NULL OR p_quantite <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantite invalide';
    END IF;

    UPDATE parts
    SET stock = stock + p_quantite
    WHERE reference = p_reference;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Reference inexistante';
    END IF;
END //

DELIMITER ;
```

```
CALL ajouter_stock('BR-001', 50);
```

## **Chapitre 7 – Transactions, atomicité et ACID**

### **Exercice 1 – Facile**

**Énoncé :** Démarrer une transaction, augmenter de 10 % le prix des pièces rouges, afficher les nouveaux prix puis annuler la transaction. Vérifier que les prix initiaux sont conservés.

**Correction :**

```
SELECT *
FROM parts
WHERE couleur = 'rouge';

START TRANSACTION;

UPDATE parts
SET prix = prix * 1.10
WHERE couleur = 'rouge';

SELECT *
FROM parts
WHERE couleur = 'rouge';

ROLLBACK;

SELECT *
FROM parts
WHERE couleur = 'rouge';
```

### **Exercice 2 – Intermédiaire**

**Énoncé :** Créer une commande pour le client numéro 1 contenant cinq exemplaires de la pièce numéro 2. Enregistrer le prix historique de la pièce et diminuer son stock. Valider l'ensemble dans une transaction.

On suppose que le client et la pièce existent et que le stock est suffisant.

**Correction :**

```
START TRANSACTION;

INSERT INTO orders (client_id)
VALUES (1);

SET @commande_id = LAST_INSERT_ID();

INSERT INTO order_items (
    commande_id,
    piece_id,
    quantite,
    prix_unitaire
)
SELECT
    @commande_id,
    id,
    5,
    prix
FROM parts
WHERE id = 2;

UPDATE parts
SET stock = stock - 5
WHERE id = 2;

COMMIT;
```

### **Exercice 3 – Difficile**

**Énoncé :** Créer une procédure permettant de commander une pièce Lego.

La procédure reçoit trois paramètres : l'identifiant du client, l'identifiant de la pièce et la quantité souhaitée.

Elle doit vérifier la quantité et le stock disponible, créer la commande, enregistrer le prix historique, diminuer le stock et garantir l'atomicité des opérations. En cas d'erreur, toutes les modifications doivent être annulées.

**Correction :**

```
DELIMITER //

CREATE PROCEDURE creer_commande(
    IN p_client_id INT,
    IN p_piece_id INT,
    IN p_quantite INT
)
BEGIN
    DECLARE v_commande_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF p_quantite IS NULL OR p_quantite <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantite invalide';
    END IF;

    UPDATE parts
    SET stock = stock - p_quantite
    WHERE id = p_piece_id
      AND stock >= p_quantite;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Piece absente ou stock insuffisant';
    END IF;

    INSERT INTO orders (client_id)
    VALUES (p_client_id);

    SET v_commande_id = LAST_INSERT_ID();

    INSERT INTO order_items (
        commande_id,
        piece_id,
        quantite,
        prix_unitaire
    )
    SELECT
        v_commande_id,
        id,
        p_quantite,
        prix
    FROM parts
    WHERE id = p_piece_id;

    COMMIT;

END //

DELIMITER ;
```

```
CALL creer_commande(1, 2, 5);
```

## **Chapitre 8 – NoSQL et JSON dans MySQL**

### **Exercice 1 – Facile**

**Énoncé :** Ajouter une colonne JSON nommée `caracteristiques` à la table `parts`. Enregistrer les dimensions et la matière de la pièce numéro 1.

**Correction :**

```
ALTER TABLE parts
ADD COLUMN caracteristiques JSON;
```

```
UPDATE parts
SET caracteristiques = '{
    "largeur": 2,
    "longueur": 4,
    "matiere": "plastique"
}'
WHERE id = 1;
```

### **Exercice 2 – Intermédiaire**

**Énoncé :** Enregistrer des caractéristiques différentes pour deux pièces Lego. La première possède des dimensions, tandis que la seconde possède un diamètre et indique si elle est motorisée. Afficher ensuite les pièces motorisées.

**Correction :**

```
UPDATE parts
SET caracteristiques = '{
    "largeur": 2,
    "longueur": 4
}'
WHERE id = 1;

UPDATE parts
SET caracteristiques = '{
    "diametre": 5,
    "motorisee": true
}'
WHERE id = 2;
```

```
SELECT
    nom,
    caracteristiques
FROM parts
WHERE caracteristiques->>'$.motorisee' = 'true';
```

### **Exercice 3 – Difficile**

**Énoncé :** Certaines pièces Lego sont compatibles avec plusieurs collections. Enregistrer ces collections sous forme de tableau JSON. Rechercher ensuite les pièces compatibles avec la collection Technic et disposant d'au moins 10 unités en stock.

**Correction :**

```
UPDATE parts
SET caracteristiques = JSON_SET(
    COALESCE(caracteristiques, JSON_OBJECT()),
    '$.collections',
    JSON_ARRAY('Technic', 'City')
)
WHERE id = 1;
```

```
UPDATE parts
SET caracteristiques = JSON_SET(
    COALESCE(caracteristiques, JSON_OBJECT()),
    '$.collections',
    JSON_ARRAY('Star Wars', 'Technic')
)
WHERE id = 2;
```

```
SELECT
    reference,
    nom,
    stock,
    caracteristiques->'$.collections'
        AS collections
FROM parts
WHERE JSON_CONTAINS(
    caracteristiques,
    '"Technic"',
    '$.collections'
) = 1
AND stock >= 10;
```

# **Exercices de synthèse – Deux requêtes difficiles**

## **Synthèse 1 – Analyse des dépenses des clients**

**Énoncé :**

Le responsable du Lego Store souhaite identifier les clients qui dépensent davantage que la moyenne.

À l'aide de deux CTE :

- Calculer les dépenses de chaque client pour les commandes payées ou expédiées.
- Calculer la moyenne des dépenses de tous les clients, y compris ceux sans achat.
- Afficher uniquement les clients dépassant cette moyenne, ainsi que l'écart par rapport à celle-ci.

**Correction :**

```
WITH bilan_clients AS (
    SELECT
        c.id,
        c.nom,
        COALESCE(
            SUM(oi.quantite * oi.prix_unitaire), 0
        ) AS montant
    FROM customers AS c
    LEFT JOIN orders AS o
        ON o.client_id = c.id
        AND o.statut IN ('payee', 'expediee')
    LEFT JOIN order_items AS oi
        ON oi.commande_id = o.id
    GROUP BY c.id, c.nom
),
moyenne_clients AS (
    SELECT AVG(montant) AS moyenne
    FROM bilan_clients
)
SELECT
    b.nom,
    b.montant,
    ROUND(m.moyenne, 2) AS moyenne,
    ROUND(b.montant - m.moyenne, 2) AS ecart
FROM bilan_clients AS b
CROSS JOIN moyenne_clients AS m
WHERE b.montant > m.moyenne
ORDER BY ecart DESC;
```

## **Synthèse 2 – Identifier les pièces à réapprovisionner**

**Énoncé :**

Le responsable du magasin souhaite anticiper les ruptures de stock.

Calculer la quantité vendue pour chaque pièce au cours des 30 derniers jours calendaires, aujourd'hui inclus, en considérant uniquement les commandes payées ou expédiées.

Identifier ensuite les pièces dont le stock actuel ne permet pas de couvrir cette quantité. Afficher la référence, le nom, le stock actuel, la quantité vendue et la quantité à réapprovisionner.

Utiliser une CTE, des jointures externes et des fonctions d'agrégation.

**Correction :**

```
WITH ventes_recentes AS (
    SELECT
        p.id,
        p.reference,
        p.nom,
        p.stock,
        COALESCE(SUM(
            CASE
                WHEN o.id IS NOT NULL
                THEN oi.quantite
                ELSE 0
            END
        ), 0) AS quantite_vendue
    FROM parts AS p
    LEFT JOIN order_items AS oi
        ON p.id = oi.piece_id
    LEFT JOIN orders AS o
        ON oi.commande_id = o.id
        AND o.statut IN ('payee', 'expediee')
        AND o.date_commande BETWEEN
            CURRENT_DATE - INTERVAL 29 DAY
            AND CURRENT_DATE
    GROUP BY
        p.id,
        p.reference,
        p.nom,
        p.stock
)
SELECT
    reference,
    nom,
    stock,
    quantite_vendue,
    quantite_vendue - stock AS a_reapprovisionner
FROM ventes_recentes
WHERE quantite_vendue > stock
ORDER BY a_reapprovisionner DESC;
```

*Conditions d'exécution : MySQL 8.0.16 ou supérieur, moteur InnoDB. Les exercices utilisent exclusivement les quatre tables du schéma fourni. Seul le chapitre NoSQL ajoute une colonne JSON. Les corrections n'ont pas été exécutées sur votre jeu de données ; les identifiants utilisés dans les exemples doivent correspondre à des enregistrements existants.*