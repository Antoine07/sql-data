# **Cours MySQL – Comprendre chaque notion pas à pas**

L'objectif est d'introduire chaque notion avec un exemple très simple, avant de passer aux exercices. Tous les exemples reprennent les tables du `schema.sql` du Lego Store.

## **Jour 1 – Le modèle relationnel**

# **Chapitre 1 – Structure des données et contraintes**

## **1.1. Le modèle relationnel**

Imaginons un magasin qui vend des pièces Lego à l'unité.

**Table&#x20;**`customers`

| id | nom   | ville |
| -- | ----- | ----- |
| 1  | Alice | Lyon  |
| 2  | Paul  | Paris |
| 3  | Marie | Lyon  |

**Table&#x20;**`parts`

| id | reference | nom    | couleur | prix | stock |
| -- | --------- | ------ | ------- | ---- | ----- |
| 1  | B001      | Brique | rouge   | 2 €  | 10    |
| 2  | B002      | Brique | bleue   | 3 €  | 20    |
| 3  | B003      | Roue   | noire   | 5 €  | 8     |
| 4  | B004      | Plaque | rouge   | 4 €  | 5     |

**Table&#x20;**`orders`

| id | client_id | statut     |
| -- | --------- | ---------- |
| 1  | 1         | payee      |
| 2  | 1         | expediee   |
| 3  | 2         | en_attente |

**Table&#x20;**`order_items`

| id | commande_id | piece_id | quantite | prix_unitaire |
| -- | ----------- | -------- | -------- | ------------- |
| 1  | 1           | 1        | 3        | 2 €           |
| 2  | 1           | 3        | 2        | 5 €           |
| 3  | 2           | 2        | 2        | 3 €           |
| 4  | 3           | 1        | 1        | 2 €           |

L'information est répartie entre plusieurs tables pour éviter les répétitions. Les identifiants permettent de retrouver les relations entre les données.

## **1.2. PRIMARY KEY**

Une clé primaire identifie une ligne de manière unique.

```
id INTEGER AUTO_INCREMENT PRIMARY KEY
```

Essayons d'insérer deux clients avec le même identifiant.

```
INSERT INTO customers (id, nom, email)
VALUES (100, 'Julie', 'julie@example.com');

INSERT INTO customers (id, nom, email)
VALUES (100, 'Thomas', 'thomas@example.com');
```

**Résultat :** la deuxième insertion est refusée.

Deux clients ne peuvent pas avoir le même identifiant.

## **1.3. FOREIGN KEY**

Une clé étrangère permet de faire référence à une ligne d'une autre table.

```
FOREIGN KEY (client_id) REFERENCES customers(id)
```

**Étape 1 :** créer une commande pour Alice.

```
INSERT INTO orders (client_id)
VALUES (1);
```

La commande est acceptée.

**Étape 2 :** créer une commande pour un client inexistant.

```
INSERT INTO orders (client_id)
VALUES (9999);
```

La commande est refusée si ce client n'existe pas.

La clé étrangère garantit la cohérence des relations.

## **1.4. UNIQUE**

Deux clients ne peuvent pas posséder la même adresse électronique.

```
INSERT INTO customers (nom, email)
VALUES ('Sophie', 'sophie@example.com');

INSERT INTO customers (nom, email)
VALUES ('Marc', 'sophie@example.com');
```

La deuxième insertion est refusée, même si les identifiants et les noms sont différents.

**Différence :** une table possède une seule clé primaire, éventuellement composée de plusieurs colonnes, mais peut posséder plusieurs contraintes `UNIQUE`.

## **1.5. NOT NULL**

Une information est obligatoire.

```
INSERT INTO customers (nom, email)
VALUES (NULL, 'test@example.com');
```

L'insertion est refusée, car le nom est obligatoire.

## **1.6. CHECK**

Une contrainte `CHECK` vérifie une règle métier.

Dans notre schéma :

```
CHECK (stock >= 0)
```

Essayons de modifier le stock.

```
UPDATE parts
SET stock = -5
WHERE id = 1;
```

La modification est refusée.

## **1.7. DEFAULT**

Une valeur est attribuée automatiquement lorsqu'elle n'est pas renseignée.

```
INSERT INTO orders (client_id)
VALUES (1);
```

Le statut par défaut est `en_attente` et la date correspond à la date du jour.

## **1.8. Contrainte UNIQUE composée**

```
UNIQUE (commande_id, piece_id)
```

Une même pièce ne peut apparaître qu'une fois dans une commande.

| commande_id | piece_id | Autorisé      |
| ----------- | -------- | ------------- |
| 1           | 1        | Oui           |
| 1           | 2        | Oui           |
| 2           | 1        | Oui           |
| 1           | 1        | Non : doublon |

C'est le couple de valeurs qui doit être unique.

## **1.9. CASCADE et RESTRICT**

Dans notre schéma :

```
ON DELETE CASCADE
```

Si une commande est supprimée, ses lignes sont automatiquement supprimées.

```
ON DELETE RESTRICT
```

Une pièce référencée dans une commande ne peut pas être supprimée.

# **Chapitre 2 – Fonctions et agrégations**

## **2.1. COUNT**

Combien de références de pièces possède le magasin ?

```
SELECT COUNT(*)
FROM parts;
```

Résultat : `4`.

## **2.2. SUM**

Combien de pièces possède le magasin en stock ?

```
SELECT SUM(stock)
FROM parts;
```

\\[ 10+20+8+5=43 \\]

Résultat : `43`.

## **2.3. AVG, MIN et MAX**

```
SELECT
    AVG(prix),
    MIN(prix),
    MAX(prix)
FROM parts;
```

| AVG  | MIN | MAX |
| ---- | --- | --- |
| 3,50 | 2   | 5   |

## **2.4. GROUP BY**

Nous souhaitons maintenant calculer le stock par couleur.

**Étape 1 :** observer les données.

| couleur | stock |
| ------- | ----- |
| rouge   | 10    |
| bleue   | 20    |
| noire   | 8     |
| rouge   | 5     |

**Étape 2 :** regrouper les couleurs identiques.

rouge

10

5

## **15**

bleue

20

## **20**

noire

8

## **8**

**Étape 3 :** écrire la requête.

```
SELECT couleur, SUM(stock)
FROM parts
GROUP BY couleur;
```

| couleur | SUM(stock) |
| ------- | ---------- |
| rouge   | 15         |
| bleue   | 20         |
| noire   | 8          |

## **2.5. HAVING**

Nous souhaitons conserver uniquement les couleurs dont le stock total dépasse 10.

```
SELECT couleur, SUM(stock)
FROM parts
GROUP BY couleur
HAVING SUM(stock) > 10;
```

| couleur | SUM(stock) |
| ------- | ---------- |
| rouge   | 15         |
| bleue   | 20         |

**Différence fondamentale :**

- `WHERE` filtre les lignes avant le regroupement.
- `HAVING` filtre les groupes après le regroupement.

## **2.6. ROUND**

Arrondir le prix moyen à deux décimales.

```
SELECT ROUND(AVG(prix), 2)
FROM parts;
```

## **2.7. COALESCE**

Remplacer une valeur `NULL` par une autre valeur.

```
SELECT COALESCE(NULL, 0);
```

Résultat : `0`.

```
SELECT COALESCE(15, 0);
```

Résultat : `15`.

La fonction retourne la première valeur non nulle.

# **Chapitre 3 – Les jointures**

## **3.1. INNER JOIN**

Nous souhaitons connaître le nom du client associé à chaque commande.

**Étape 1 :** observer les deux tables.

**customers**

| id | nom   |
| -- | ----- |
| 1  | Alice |
| 2  | Paul  |
| 3  | Marie |

**orders**

| id | client_id |
| -- | --------- |
| 1  | 1         |
| 2  | 1         |
| 3  | 2         |

**Étape 2 :** chercher les correspondances entre les identifiants.

**Étape 3 :** écrire la jointure.

```
SELECT c.nom, o.id
FROM customers AS c
INNER JOIN orders AS o
    ON c.id = o.client_id;
```

| nom   | id |
| ----- | -- |
| Alice | 1  |
| Alice | 2  |
| Paul  | 3  |

Marie n'apparaît pas, car elle n'a passé aucune commande.

## **3.2. LEFT JOIN**

Nous souhaitons conserver tous les clients, même sans commande.

Il suffit de remplacer `INNER JOIN` par `LEFT JOIN`.

```
SELECT c.nom, o.id
FROM customers AS c
LEFT JOIN orders AS o
    ON c.id = o.client_id;
```

| nom   | id   |
| ----- | ---- |
| Alice | 1    |
| Alice | 2    |
| Paul  | 3    |
| Marie | NULL |

INNER JOINLEFT JOINRIGHT JOIN

Résultat de la jointure

| Client | Commande |
| ------ | -------- |
| Alice  | 1        |
| Alice  | 2        |
| Paul   | 3        |

Seules les lignes qui ont une correspondance sont conservées.

## **3.3. RIGHT JOIN**

```
SELECT c.nom, o.id
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.id = o.client_id;
```

Toutes les lignes de la table de droite (`orders`) sont conservées.

Dans notre exemple, le résultat est identique à celui du `INNER JOIN`, car chaque commande possède obligatoirement un client existant.

## **3.4. Jointure et agrégation**

Combien de commandes chaque client a-t-il passées ?

```
SELECT c.nom, COUNT(o.id)
FROM customers AS c
LEFT JOIN orders AS o
    ON c.id = o.client_id
GROUP BY c.id, c.nom;
```

| nom   | COUNT(o.id) |
| ----- | ----------- |
| Alice | 2           |
| Paul  | 1           |
| Marie | 0           |

Attention : `COUNT(*)` retournerait 1 pour Marie, alors que `COUNT(o.id)` ignore les valeurs `NULL`.

# **Chapitre 4 – Les CTE**

## **4.1. WITH**

Une CTE est un résultat intermédiaire nommé, utilisable pendant une requête.

**Étape 1 :** sélectionner les pièces dont le prix dépasse 2 €.

```
SELECT *
FROM parts
WHERE prix > 2;
```

**Étape 2 :** donner un nom à ce résultat.

```
WITH pieces_cheres AS (
    SELECT *
    FROM parts
    WHERE prix > 2
)
SELECT *
FROM pieces_cheres;
```

**Étape 3 :** utiliser ce résultat pour effectuer un autre traitement.

```
WITH pieces_cheres AS (
    SELECT *
    FROM parts
    WHERE prix > 2
)
SELECT *
FROM pieces_cheres
WHERE stock >= 10;
```

**Table parts**

Brique rouge, Brique bleue, Roue, Plaque

WHERE prix > 2

**CTE pieces_cheres**

Brique bleue, Roue, Plaque

WHERE stock >= 10

**Résultat final**

Brique bleue

Une CTE permet de décomposer un problème en plusieurs étapes.

## **4.2. Plusieurs CTE**

**Étape 1 :** calculer le prix moyen.

**Étape 2 :** rechercher les pièces plus chères que cette moyenne.

```
WITH moyenne AS (
    SELECT AVG(prix) AS prix_moyen
    FROM parts
),
pieces_cheres AS (
    SELECT *
    FROM parts
    WHERE prix > (
        SELECT prix_moyen
        FROM moyenne
    )
)
SELECT *
FROM pieces_cheres;
```

Prix moyen : 3,50 €.

| nom    | prix |
| ------ | ---- |
| Roue   | 5 €  |
| Plaque | 4 €  |

## **4.3. UNION et UNION ALL**

`UNION ALL` rassemble les résultats de plusieurs requêtes.

```
SELECT 'rouge' AS couleur

UNION ALL

SELECT 'rouge'

UNION ALL

SELECT 'bleue';
```

| couleur |
| ------- |
| rouge   |
| rouge   |
| bleue   |

Avec `UNION`, les doublons sont supprimés.

## **4.4. CTE récursive**

Générons simplement les nombres de 1 à 5.

```
WITH RECURSIVE nombres AS (
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM nombres
    WHERE n < 5
)
SELECT *
FROM nombres;
```

Simulation de la récursion

### **1**

### **?**

### **?**

### **?**

### **?**

Initialisation : SELECT 1

RecommencerÉtape suivante

Une CTE récursive contient une valeur initiale, une règle de progression et une condition d'arrêt.

# **Chapitre 5 – Les vues**

## **5.1. CREATE VIEW**

Imaginons que nous exécutons régulièrement cette requête :

```
SELECT *
FROM parts
WHERE stock > 0;
```

Nous pouvons l'enregistrer sous forme de vue.

```
CREATE VIEW v_disponibles AS
SELECT *
FROM parts
WHERE stock > 0;
```

Il suffit ensuite d'écrire :

```
SELECT *
FROM v_disponibles;
```

## **5.2. Interroger une vue**

Une vue peut être interrogée comme une table.

```
SELECT *
FROM v_disponibles
WHERE couleur = 'rouge';
```

## **5.3. Différence entre une table, une CTE et une vue**

| Notion | Fonction                                          |
| ------ | ------------------------------------------------- |
| Table  | Stocke les données                                |
| CTE    | Nomme un résultat pendant une requête             |
| Vue    | Enregistre une définition de requête réutilisable |

Une vue MySQL ordinaire ne stocke pas indépendamment le résultat de la requête. Si le stock d'une pièce change, le résultat de la vue peut également changer.

# **Jour 2 – Programmation SQL**

# **Chapitre 6 – Les procédures stockées**

## **6.1. Une procédure sans paramètre**

Une procédure permet d'enregistrer un ensemble d'instructions SQL que l'on pourra exécuter à la demande.

**Étape 1 :** écrire une requête simple.

```
SELECT *
FROM parts;
```

**Étape 2 :** placer cette requête dans une procédure.

```
DELIMITER //

CREATE PROCEDURE afficher_pieces()
BEGIN
    SELECT *
    FROM parts;
END //

DELIMITER ;
```

**Étape 3 :** appeler la procédure.

```
CALL afficher_pieces();
```

## **6.2. DELIMITER**

Une procédure peut contenir plusieurs instructions terminées par `;`.

```
DELIMITER //
```

Cette instruction demande au client MySQL d'utiliser temporairement `//` pour délimiter l'instruction complète de création de la procédure.

```
DELIMITER ;
```

Rétablit le séparateur habituel.

## **6.3. Paramètre IN**

Nous souhaitons choisir la couleur des pièces à afficher.

```
DELIMITER //

CREATE PROCEDURE chercher_pieces(
    IN p_couleur VARCHAR(50)
)
BEGIN
    SELECT *
    FROM parts
    WHERE couleur = p_couleur;
END //

DELIMITER ;
```

Premier appel :

```
CALL chercher_pieces('rouge');
```

Deuxième appel :

```
CALL chercher_pieces('bleue');
```

`IN` permet de transmettre une valeur à la procédure.

## **6.4. Paramètre OUT**

Nous souhaitons récupérer une valeur calculée par la procédure.

```
DELIMITER //

CREATE PROCEDURE compter_pieces(
    OUT p_total INT
)
BEGIN
    SELECT COUNT(*)
    INTO p_total
    FROM parts;
END //

DELIMITER ;
```

Appel :

```
CALL compter_pieces(@total);

SELECT @total;
```

Procédure

COUNT(\*)

@total

# **4**

`OUT` permet de récupérer un résultat dans une variable.

## **6.5. DECLARE et SELECT INTO**

Créer une variable locale et lui attribuer le stock d'une pièce.

```
DELIMITER //

CREATE PROCEDURE afficher_stock()
BEGIN
    DECLARE v_stock INT;

    SELECT stock
    INTO v_stock
    FROM parts
    WHERE id = 1;

    SELECT v_stock;
END //

DELIMITER ;
```

```
CALL afficher_stock();
```

Résultat : `10`.

`DECLARE` crée la variable. `SELECT INTO` y place le résultat.

## **6.6. IF et ELSE**

Nous souhaitons savoir si une quantité commandée est valide.

```
DELIMITER //

CREATE PROCEDURE verifier_quantite(
    IN p_quantite INT
)
BEGIN
    IF p_quantite > 0 THEN
        SELECT 'Quantite valide';
    ELSE
        SELECT 'Quantite invalide';
    END IF;
END //

DELIMITER ;
```

```
CALL verifier_quantite(5);
CALL verifier_quantite(-2);
```

## **6.7. SIGNAL**

Au lieu d'afficher un message, nous pouvons déclencher une véritable erreur SQL.

```
DELIMITER //

CREATE PROCEDURE controler_quantite(
    IN p_quantite INT
)
BEGIN
    IF p_quantite IS NULL OR p_quantite <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantite invalide';
    END IF;
END //

DELIMITER ;
```

```
CALL controler_quantite(-2);
```

La procédure déclenche une erreur.

`45000` correspond à une exception définie par l'utilisateur.

# **Chapitre 7 – Transactions et atomicité**

## **7.1. Pourquoi une transaction ?**

Un client souhaite acheter trois briques.

Il faut réaliser plusieurs opérations :

1. Créer la commande.
2. Enregistrer les briques commandées.
3. Diminuer le stock.

Si la troisième opération échoue, il ne faut pas conserver une commande incohérente.

## **7.2. START TRANSACTION et ROLLBACK**

Le stock initial de la pièce numéro 1 est de 10.

```
START TRANSACTION;

UPDATE parts
SET stock = stock - 3
WHERE id = 1;

SELECT stock
FROM parts
WHERE id = 1;
```

Résultat : `7`.

Nous annulons la modification :

```
ROLLBACK;
```

```
SELECT stock
FROM parts
WHERE id = 1;
```

Résultat : `10`.

## **7.3. COMMIT**

Cette fois-ci, nous souhaitons valider la modification.

```
START TRANSACTION;

UPDATE parts
SET stock = stock - 3
WHERE id = 1;

COMMIT;
```

Le stock est désormais de 7.

### **Simulateur de transaction**

Stock validé

# **10**

Stock visible dans la session

# **10**

Aucune transaction en cours

Acheter 3 pièces

COMMIT

ROLLBACK

Réinitialiser

## **7.4. Atomicité**

Toutes les opérations d'une transaction doivent être validées ensemble, ou toutes annulées.

**Transaction réussie**

&#x20;Créer la commande

&#x20;Ajouter les pièces

&#x20;Modifier le stock

COMMIT

Tout est enregistré.

**Transaction échouée**

&#x20;Créer la commande

&#x20;Ajouter les pièces

&#x20;Modifier le stock

ROLLBACK

Tout est annulé.

## **7.5. DECLARE EXIT HANDLER**

MySQL peut intercepter une erreur dans une procédure.

Prenons un exemple volontairement simple.

```
DELIMITER //

CREATE PROCEDURE test_transaction()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    UPDATE parts
    SET stock = stock + 5
    WHERE id = 1;

    UPDATE parts
    SET stock = -10
    WHERE id = 1;

    COMMIT;
END //

DELIMITER ;
```

```
CALL test_transaction();
```

**Exécution pas à pas, avec un stock initial de 10 :**

| Étape | Instruction       | Stock            |
| ----- | ----------------- | ---------------- |
| 1     | START TRANSACTION | 10               |
| 2     | Ajouter 5 pièces  | 15               |
| 3     | Stock négatif     | Erreur CHECK     |
| 4     | EXIT HANDLER      | 15               |
| 5     | ROLLBACK          | 10               |
| 6     | RESIGNAL          | Erreur transmise |

Le `COMMIT` n'est jamais exécuté.

## **7.6. Les propriétés ACID**

| Propriété  | Exemple Lego Store                                                  |
| ---------- | ------------------------------------------------------------------- |
| Atomicité  | La commande est entièrement validée ou annulée.                     |
| Cohérence  | Le stock ne peut pas devenir négatif.                               |
| Isolation  | Deux clients ne doivent pas pouvoir acheter la même dernière pièce. |
| Durabilité | Une commande validée reste enregistrée après un redémarrage normal. |

# **Chapitre 8 – NoSQL et JSON dans MySQL**

## **8.1. Pourquoi utiliser du JSON ?**

Toutes les pièces Lego ne possèdent pas les mêmes caractéristiques.

Une brique possède une largeur et une longueur.

```
{
    "largeur": 2,
    "longueur": 4
}
```

Une roue possède un diamètre.

```
{
    "diametre": 5
}
```

Un moteur possède une puissance.

```
{
    "puissance": 12,
    "tension": 9
}
```

Le JSON permet de conserver des structures différentes dans une même colonne.

## **8.2. Ajouter une colonne JSON**

```
ALTER TABLE parts
ADD COLUMN caracteristiques JSON;
```

## **8.3. Enregistrer du JSON**

```
UPDATE parts
SET caracteristiques = '{
    "largeur": 2,
    "longueur": 4
}'
WHERE id = 1;
```

```
UPDATE parts
SET caracteristiques = '{
    "diametre": 5
}'
WHERE id = 3;
```

La table contient désormais des documents JSON de structures différentes.

## **8.4. Lire une propriété JSON**

```
SELECT
    nom,
    caracteristiques->'$.largeur'
FROM parts;
```

| nom          | largeur |
| ------------ | ------- |
| Brique rouge | 2       |
| Brique bleue | NULL    |
| Roue         | NULL    |
| Plaque       | NULL    |

Le symbole `$` représente la racine du document JSON.

## **8.5. Différence entre&#x20;**`->`**&#x20;et&#x20;**`->>`

Prenons ce document :

```
{
    "matiere": "plastique"
}
```

```
SELECT caracteristiques->'$.matiere'
FROM parts;
```

Retourne une valeur JSON : `"plastique"`.

```
SELECT caracteristiques->>'$.matiere'
FROM parts;
```

Retourne une chaîne SQL : `plastique`.

## **8.6. JSON_SET**

Ajouter une propriété sans remplacer tout le document.

**Avant :**

```
{
    "largeur": 2,
    "longueur": 4
}
```

**Requête :**

```
UPDATE parts
SET caracteristiques = JSON_SET(
    caracteristiques,
    '$.matiere',
    'plastique'
)
WHERE id = 1;
```

**Après :**

```
{
    "largeur": 2,
    "longueur": 4,
    "matiere": "plastique"
}
```

## **8.7. Les tableaux JSON**

Une pièce peut appartenir à plusieurs collections Lego.

```
{
    "collections": ["Technic", "City"]
}
```

Enregistrer cette information :

```
UPDATE parts
SET caracteristiques = JSON_SET(
    COALESCE(caracteristiques, JSON_OBJECT()),
    '$.collections',
    JSON_ARRAY('Technic', 'City')
)
WHERE id = 1;
```

Rechercher les pièces appartenant à la collection Technic :

```
SELECT nom
FROM parts
WHERE JSON_CONTAINS(
    caracteristiques,
    '"Technic"',
    '$.collections'
) = 1;
```

## **8.8. Comparaison SQL et NoSQL**

| Modèle relationnel            | Modèle documentaire              |
| ----------------------------- | -------------------------------- |
| Colonnes prédéfinies          | Propriétés variables             |
| Tables et lignes              | Documents                        |
| Relations par clés étrangères | Imbrication possible des données |
| Structure rigoureuse          | Structure flexible               |

MySQL reste une base de données relationnelle, mais son type JSON permet d'aborder certains principes des bases documentaires sans installer MongoDB.

*Note pédagogique : les données présentées sont fictives et servent à illustrer les résultats pas à pas. Les exemples respectent les noms de votre schéma SQL. Les manipulations modifiant les données sont à réaliser sur une base de test, idéalement en réinitialisant les données entre les chapitres. Les exemples supposent MySQL 8.0.16 ou supérieur avec InnoDB et n'ont pas été exécutés sur votre base réelle.*