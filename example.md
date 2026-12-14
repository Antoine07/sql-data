# Douze requêtes expliquées pour le LEGO Store

Ces exemples suivent l’ordre des [chapitres du cours](docs/index.html). Ils utilisent **MySQL 8.4** et le jeu initial de la base **`lego_store`**. Une vente validée est une commande payée ou expédiée. Son montant HT se calcule au prix enregistré sur chaque ligne au moment de la vente.

Depuis le dossier du projet, ouvrez le client avec `docker compose exec mysql mysql -u atelier -p lego_store` (mot de passe `atelier`). Chaque chapitre est indépendant. Pour les exemples en plusieurs instructions, exécutez le bloc entier dans la même session du client MySQL.

## 1. Modélisation relationnelle — vérifier le grain d’un ticket

Pourquoi stocker une quantité si une ligne possède déjà un identifiant ? Comptez séparément les lignes, les références distinctes et les unités d’une commande.

```sql
SELECT c.id AS commande,
       -- Une ligne de ticket représente une référence, même si plusieurs unités sont vendues.
       COUNT(l.id) AS lignes,
       COUNT(DISTINCT l.piece_id) AS references_distinctes,
       COALESCE(SUM(l.quantite), 0) AS unites,
       -- La quantité est valorisée au prix historique de la ligne.
       COALESCE(SUM(l.quantite * l.prix_unitaire), 0) AS montant_ht
FROM orders AS c
-- Un ticket vide reste présent. Ses comptages et ses sommes ramenées à zéro valent 0.
LEFT JOIN order_items AS l ON l.commande_id = c.id
WHERE c.id = 1
GROUP BY c.id;
```

**Lecture du code.** Le `LEFT JOIN` part de l’en-tête du ticket et préserve même une commande vide. Dans ce cas, `COUNT(l.id)` donne zéro et `COALESCE` ramène les sommes à zéro. L’unicité de `(commande_id, piece_id)` explique pourquoi les deux comptages sont égaux. Une même ligne peut toutefois représenter plusieurs exemplaires.

**Contrôle.** La commande 1 contient **4 lignes, 4 références et 14 unités**, pour **19,60 € HT**. Un changement du prix catalogue dans `parts` ne modifierait pas ce montant historique.

### Exercice intermédiaire — Compter les enfants de chaque commande

Pour chaque commande, affichez son identifiant, le nombre de références distinctes et le nombre total d’unités. Conservez une ligne par commande, même pour un ticket vide. Expliquez quelle clé empêche une même pièce d’occuper deux lignes du ticket.

**Pour vérifier.** Le jeu initial donne 250 lignes de résultat. La somme des nombres de références par commande vaut 1 000. La commande 1 contient 14 unités.

### Exercice difficile — Modéliser une livraison partielle

Une commande peut être expédiée en plusieurs colis. Dessinez les clés de deux nouvelles tables, `shipments` et `shipment_items`, puis écrivez le DDL InnoDB. Faites garantir par les clés étrangères que le colis et la ligne livrée appartiennent à la même commande. Écrivez ensuite un contrôle qui signale les quantités cumulées supérieures aux quantités achetées.

**Pour vérifier.** Pour une ligne de 5 unités, deux livraisons de 2 et 3 sont conformes. Une unité supplémentaire doit produire un dépassement de 1. Une ligne d’une autre commande doit être rejetée par une clé étrangère.

## 2. Introduction et révisions SQL — reprendre un catalogue au dernier prix lu

La première page se termine sur la pièce 10 à 0,50 €. Comment obtenir les cinq références disponibles suivantes, y compris celles qui ont le même prix ?

```sql
SELECT id, reference, prix, stock
FROM parts
WHERE stock > 0
  -- À 0,50 €, reprendre après la pièce 10. Tous les prix supérieurs sont aussi candidats.
  AND (prix > 0.50 OR (prix = 0.50 AND id > 10))
-- L’identifiant départage les pièces de même prix avant de retenir les cinq suivantes.
ORDER BY prix, id
LIMIT 5;
```

**Lecture du code.** Le curseur est le couple `(prix, id)`. La première branche prend tous les prix supérieurs. La seconde reprend au milieu du groupe à 0,50 €. Les parenthèses appliquent le filtre de stock aux deux branches. `ORDER BY` reprend exactement les deux clés du curseur avant que `LIMIT` ne coupe la page.

**Contrôle.** Les identifiants sont **21, 50, 17, 46, 13**, dans cet ordre. Avec le seul filtre `prix > 0.50`, les pièces 21 et 50 disparaissent de la pagination.

### Exercice intermédiaire — Afficher la page suivante

Reprenez la pagination de l’exemple avec cinq références disponibles par page. Utilisez le dernier couple prix–identifiant de la page obtenue pour écrire la requête de la page suivante.

**Pour vérifier.** Après la pièce 13 à 0,70 €, vous devez lire, dans cet ordre, les pièces 42, 38, 34, 30 et 26. Les deux pages sont disjointes.

### Exercice difficile — Revenir à la page précédente

À partir du premier couple de cette nouvelle page, écrivez une requête qui retrouve les cinq pièces disponibles précédentes. Sélectionnez les voisines les plus proches du curseur, puis présentez-les dans l’ordre croissant habituel. Traitez les égalités de prix sans OFFSET.

**Pour vérifier.** En partant de la pièce 42 à 0,70 €, la requête restitue 21, 50, 17, 46 et 13 dans cet ordre. Au début du catalogue, elle renvoie zéro ligne.

## 3. Contraintes et intégrité des données — expliquer le rejet d’un lot

Avant d’importer des lignes, prévoyons quelle règle empêcherait leur insertion. La commande 1 contient déjà la pièce 4.

```sql
-- Chaque ligne simule une proposition d’import. UNION ALL conserve tous les essais.
WITH batch_rows (essai, commande_id, piece_id, quantite) AS (
    SELECT 1, 1,  4, 2 UNION ALL
    SELECT 2, 1, 50, 0 UNION ALL
    SELECT 3, 1, 99, 2 UNION ALL
    SELECT 4, 1, 50, 2
)
SELECT b.essai,
       -- La première condition vraie détermine le motif affiché.
       CASE
           WHEN b.quantite IS NULL OR b.quantite <= 0 THEN 'quantité invalide'
           WHEN c.id IS NULL THEN 'commande inconnue'
           WHEN p.id IS NULL THEN 'pièce inconnue'
           WHEN l.id IS NOT NULL THEN 'pièce déjà présente'
           ELSE 'admissible'
       END AS diagnostic
FROM batch_rows AS b
-- Un parent absent donne un identifiant NULL, ce qui permet de diagnostiquer la ligne.
LEFT JOIN orders AS c ON c.id = b.commande_id
LEFT JOIN parts AS p ON p.id = b.piece_id
-- Un doublon existe si la pièce figure déjà dans cette même commande.
LEFT JOIN order_items AS l
       ON l.commande_id = b.commande_id AND l.piece_id = b.piece_id
ORDER BY b.essai;
```

**Lecture du code.** Les jointures externes gardent les quatre propositions, y compris celles qui pointent vers un parent absent. La dernière jointure recherche la clé composée dans les lignes déjà enregistrées. `CASE` affiche le premier défaut rencontré. Ici le prix est supposé valide et les essais sont évalués séparément contre la base initiale. Lors de l’écriture réelle, les contraintes contrôlent aussi les conflits entre lignes du lot ou entre transactions concurrentes.

**Contrôle.** Les diagnostics successifs sont **pièce déjà présente**, **quantité invalide**, **pièce inconnue**, puis **admissible**.

### Exercice intermédiaire — Signaler plusieurs erreurs pour une ligne

Ajoutez au lot de l’exemple un cinquième essai avec la commande 999, la pièce 99 et une quantité de 0. Produisez une ligne par règle violée avec le numéro d’essai et son motif. Un même essai doit pouvoir apparaître plusieurs fois.

**Pour vérifier.** Le cinquième essai produit trois motifs. L’essai 1 signale un doublon et l’essai 4 ne produit aucun motif.

### Exercice difficile — Détecter aussi les collisions dans le lot

Ajoutez au lot initial une cinquième proposition identique à l’essai 4. Classez toutes les propositions de même couple commande–pièce par numéro d’essai. Gardez la première proposition valide et rejetez les répétitions suivantes. Distinguez une collision avec la base d’une collision interne au lot.

**Pour vérifier.** Les essais 4 et 5 visent tous deux le couple (1, 50). Seul l’essai 4 est admissible. L’essai 1 reste un doublon de la base.

## 4. Fonctions SQL — appliquer une remise et arrondir au bon moment

Le magasin propose 15 % de remise à partir de 200 unités en stock et 5 % à partir de 100. Calculons le TTC d’un lot de trois pièces, arrondi une seule fois à la fin.

```sql
SELECT pricing.reference,
       -- Normaliser la référence et la couleur avant de les réunir sur l’étiquette.
       CONCAT(UPPER(TRIM(pricing.reference)), ' / ', LOWER(pricing.couleur)) AS etiquette,
       pricing.prix AS prix_catalogue_ht,
       ROUND(100 * (1 - pricing.facteur), 0) AS remise_pct,
       -- Appliquer la remise aux trois unités, puis la TVA de 20 %, avant l’arrondi final.
       ROUND(3 * pricing.prix * pricing.facteur * 1.20, 2) AS lot_ttc
FROM (
    SELECT reference, couleur, prix,
           -- Tester le seuil de 200 en premier. Un facteur de 0,85 laisse 85 % du prix à payer.
           CASE WHEN stock >= 200 THEN 0.85
                WHEN stock >= 100 THEN 0.95
                ELSE 1.00 END AS facteur
    FROM parts
    WHERE id IN (1, 5)
) AS pricing
ORDER BY pricing.reference;
```

**Lecture du code.** Le `CASE` teste le seuil le plus haut en premier, puisque 200 satisfait aussi la condition `>= 100`. La requête extérieure réutilise le facteur pour deux calculs. Le prix est de type `DECIMAL` et les constantes sont décimales. Le dernier `ROUND` applique la convention d’arrondi au total du lot.

**Contrôle.** BR-001 donne **0,36 € TTC** sans remise. BR-005 donne **1,53 € TTC** avec 15 % de remise. Arrondir d’abord son prix unitaire HT remisé modifierait le résultat.

### Application — Calculer un montant sans remise renseignée

Une caisse vend trois pièces à 4 € HT l’unité. Calculez le montant net de chaque vente lorsque la remise est absente, vaut 0 % ou vaut 25 %. Ici, un champ `discount` à `NULL` signifie que le magasin n’accorde aucune remise. Prédisez les trois montants avant d’exécuter la requête.

```sql
WITH sales (quantity, price, discount) AS (
    SELECT 3, 4.00, NULL     -- Aucune remise renseignée.
    UNION ALL
    SELECT 3, 4.00, 0.00     -- Remise explicitement fixée à 0 %.
    UNION ALL
    SELECT 3, 4.00, 0.25     -- Remise de 25 %.
)
SELECT
    -- COALESCE remplace une remise absente par zéro.
    quantity * price * (1 - COALESCE(discount, 0))
    AS net_amount
FROM sales;
```

**Pour vérifier.** Sans remise renseignée, le client paie **12 €**. Une remise explicite de 0 % donne aussi **12 €**. Avec 25 % de remise, le client paie les trois quarts du prix, soit **9 €**. Remplacez ensuite `COALESCE(discount, 0)` par `discount` : pour la vente sans remise renseignée, le calcul renvoie alors `NULL`.

### Exercice intermédiaire — Tester les frontières d’un tarif

Construisez quatre cas de test de stocks 99, 100, 199 et 200 pour une pièce vendue 0,50 € HT. Calculez la remise et le TTC pour trois unités avec la règle d’arrondi de l’exemple.

**Pour vérifier.** Les remises sont 0 %, 5 %, 5 % et 15 %. Les montants des lots sont respectivement 1,80 €, 1,71 €, 1,71 € et 1,53 €.

### Exercice difficile — Mesurer l’effet de deux arrondis

Pour chaque référence du catalogue, calculez le TTC de trois unités selon deux conventions. Dans A, arrondissez uniquement le TTC final. Dans B, arrondissez le prix unitaire HT remisé au centime avant de multiplier par trois et d’appliquer la TVA, puis arrondissez le TTC final. Affichez les références dont les deux montants diffèrent et l’écart signé B − A.

**Pour vérifier.** BR-005 apparaît avec 1,53 € pour A, 1,55 € pour B et un écart de +0,02 €. BR-001 est absente.

## 5. Agrégations et statistiques — mesurer la part des gros paniers

En janvier, quelle proportion des commandes validées a atteint 20 € HT ? Le seuil s’applique au total de chaque commande, même lorsqu’aucune de ses lignes ne vaut 20 €.

```sql
SELECT COUNT(*) AS paniers,
       -- Chaque panier de 20 € ou plus contribue pour 1 au comptage.
       SUM(CASE WHEN total_ht >= 20 THEN 1 ELSE 0 END) AS paniers_de_20_euros,
       -- La moyenne des indicateurs 0 et 1 donne la proportion de paniers qui atteignent le seuil.
       ROUND(100 * AVG(CASE WHEN total_ht >= 20 THEN 1 ELSE 0 END), 2) AS part_pct,
       ROUND(AVG(total_ht), 2) AS panier_moyen_ht
FROM (
    SELECT c.id, COALESCE(SUM(l.quantite * l.prix_unitaire), 0) AS total_ht
    FROM orders AS c
    LEFT JOIN order_items AS l ON l.commande_id = c.id
    -- Inclure tout janvier en prenant le 1er février comme borne supérieure exclue.
    WHERE c.date_commande >= '2026-01-01' AND c.date_commande < '2026-02-01'
      AND c.statut IN ('payee', 'expediee')
    -- Calculer un total par commande avant de comparer ce total au seuil de 20 €.
    GROUP BY c.id
) AS january_orders;
```

**Lecture du code.** Le regroupement intérieur produit une ligne par panier. À l’extérieur, la somme des indicateurs 0/1 compte les paniers au-dessus du seuil ou égaux à celui-ci. Leur moyenne donne la proportion, car chaque commande contribue exactement une fois au dénominateur.

**Contrôle.** **11 paniers sur 38** atteignent le seuil, soit **28,95 %**. Le panier moyen vaut **16,14 € HT**.

### Exercice intermédiaire — Comparer deux populations de paniers

Pour janvier, répartissez les commandes validées en deux tranches selon que leur montant atteint ou non 20 € HT. Affichez l’effectif et le CA de chaque tranche. Une commande doit contribuer à une seule tranche.

**Pour vérifier.** Vous devez obtenir 27 paniers sous 20 € et 11 à partir de 20 €. La somme des deux chiffres d’affaires vaut 613,27 €.

### Exercice difficile — Calculer la médiane mensuelle

Calculez le panier médian de chaque mois ayant des ventes validées. Classez les montants dans chaque mois avec ROW_NUMBER et comptez les paniers de la partition. Si l’effectif est pair, prenez la moyenne des deux montants centraux. Arrondissez seulement le résultat final.

**Pour vérifier.** En janvier, les rangs 19 et 20 donnent une médiane de 14,41 €. En avril, le rang 20 sur 39 donne 15,70 €.

## 6. Jointures internes et externes — conserver les clients sans vente

Le service clientèle compare Alice et le client 100. Il veut une ligne par client, y compris lorsqu’il n’existe aucune commande validée.

```sql
SELECT cl.id, cl.nom,
       -- Une commande peut avoir plusieurs lignes de vente. Son identifiant compte une seule fois.
       COUNT(DISTINCT c.id) AS commandes_validees,
       COALESCE(SUM(l.quantite * l.prix_unitaire), 0) AS depense_ht,
       -- La date la plus récente reste NULL pour un client sans achat validé.
       MAX(c.date_commande) AS dernier_achat
FROM customers AS cl
-- Filtrer les statuts dans la jointure pour conserver aussi le client sans vente.
LEFT JOIN orders AS c
       ON c.client_id = cl.id AND c.statut IN ('payee', 'expediee')
LEFT JOIN order_items AS l ON l.commande_id = c.id
WHERE cl.id IN (1, 100)
GROUP BY cl.id, cl.nom
ORDER BY cl.id;
```

**Lecture du code.** Le statut appartient à `ON` pour filtrer les commandes à rattacher au client. Le déplacer dans `WHERE` éliminerait le client sans correspondance. Après la deuxième jointure, une commande apparaît une fois par ligne de vente. `COUNT(DISTINCT c.id)` corrige cette répétition pour le nombre de commandes, tandis que `SUM` doit bien lire toutes les lignes pour calculer la dépense.

**Contrôle.** Alice a **2 commandes validées pour 35,60 € HT**. Le client 100 apparaît avec **0 commande**, **0 €** et une date de dernier achat à `NULL`.

### Exercice intermédiaire — Retrouver les clients sans achat validé

Retournez les identifiants de tous les clients qui n’ont aucune commande payée ou expédiée. Utilisez une jointure externe, puis écrivez la version équivalente avec NOT EXISTS.

**Pour vérifier.** Les deux versions doivent donner exactement les mêmes 20 clients. Le client 100 en fait partie.

### Exercice difficile — Distinguer deux raisons de ne pas vendre

Pour chaque pièce sans vente validée, indiquez si elle apparaît exclusivement sur des commandes non validées ou si elle n’a jamais figuré sur une commande. Agrégez par pièce avant de compter les références de chaque catégorie.

**Pour vérifier.** Huit références sont concernées. BR-045 est la seule présente uniquement sur des commandes non validées. Les sept autres n’ont aucune ligne de commande.

## 7. CTE et décomposition des requêtes — mesurer la variation après un mois sans vente

Le magasin veut six lignes, de janvier à juin, même si mars ne contient aucune vente. La variation doit comparer deux mois civils consécutifs.

```sql
WITH RECURSIVE calendar_months (mois) AS (
    -- Janvier est le premier mois du calendrier.
    SELECT DATE '2026-01-01'
    UNION ALL
    -- Avancer d’un mois depuis la ligne précédente. Juin est produit à partir de mai.
    SELECT mois + INTERVAL 1 MONTH FROM calendar_months WHERE mois < '2026-06-01'
), sales AS (
    SELECT m.mois, COALESCE(SUM(l.quantite * l.prix_unitaire), 0) AS ca
    FROM calendar_months AS m
    -- Rattacher les ventes au mois du calendrier. Mars garde sa ligne même sans commande.
    LEFT JOIN orders AS c ON c.date_commande >= m.mois
         AND c.date_commande < m.mois + INTERVAL 1 MONTH
         AND c.statut IN ('payee', 'expediee')
    LEFT JOIN order_items AS l ON l.commande_id = c.id
    GROUP BY m.mois
), sales_trend AS (
    -- Après regroupement, la ligne précédente correspond au mois civil précédent.
    SELECT mois, ca, LAG(ca) OVER (ORDER BY mois) AS precedent FROM sales
)
SELECT mois, ca, precedent,
       -- Si le mois précédent vaut zéro, NULLIF donne NULL et le taux reste indéfini.
       ROUND(100 * (ca - precedent) / NULLIF(precedent, 0), 2) AS variation_pct
FROM sales_trend
ORDER BY mois;
```

**Lecture du code.** L’ancre fixe janvier et la récursion s’arrête après avoir produit juin. La CTE `sales` place les ventes dans des intervalles mensuels contigus. La fenêtre `LAG` s’applique après ce regroupement : sa ligne précédente est donc toujours le mois précédent. `NULLIF` rend le taux indéfini lorsque le montant de départ vaut zéro.

**Contrôle.** Mars passe de **703,51 € à 0 €**, soit **−100 %**. Avril remonte à **618,25 €**. Son taux vaut `NULL`, puisque sa base de comparaison est nulle.

### Exercice intermédiaire — Calculer le cumul depuis janvier

Sur les six mois du calendrier, ajoutez au CA mensuel le CA cumulé depuis janvier. Spécifiez l’ordre des mois et la fenêtre de cumul. Conservez une ligne pour le mois sans vente.

**Pour vérifier.** Le cumul de février et celui de mars sont tous deux de 1 316,78 €. En juin, il atteint 3 193,39 €.

### Exercice difficile — Identifier les séquences de mois performants

Recherchez les suites consécutives de mois dont le CA atteint au moins 600 €. À partir du calendrier complet, repérez les débuts de série avec LAG, numérotez les séries par somme cumulée, puis renvoyez début, fin, durée et CA total pour chacune.

**Pour vérifier.** Deux séries doivent apparaître : janvier–février (2 mois, 1 316,78 €) et avril–juin (3 mois, 1 876,61 €). Mars sépare les séries.

## 8. Vues SQL — publier un montant fiable par commande

Deux rapports doivent partager la même définition d’une vente. Créons une vue qui garantit une ligne par commande validée, puis utilisons-la pour calculer le bilan de janvier.

```sql
-- Enregistrer la règle commune aux rapports de ventes.
CREATE VIEW sample_valid_orders AS
SELECT c.id AS commande_id, c.date_commande,
       COALESCE(SUM(l.quantite * l.prix_unitaire), 0) AS montant_ht
FROM orders AS c
LEFT JOIN order_items AS l ON l.commande_id = c.id
WHERE c.statut IN ('payee', 'expediee')
-- Ramener les lignes de vente à un montant par commande validée.
GROUP BY c.id, c.date_commande;

-- La vue fournit déjà une ligne par panier. Le rapport peut donc compter ses lignes.
SELECT COUNT(*) AS commandes, SUM(montant_ht) AS ca_ht
FROM sample_valid_orders
WHERE date_commande >= '2026-01-01' AND date_commande < '2026-02-01';

-- Retirer la définition de démonstration après la lecture du rapport.
DROP VIEW sample_valid_orders;
```

**Lecture du code.** Le filtre de statut et le prix historique sont définis dans la vue. Le rapport choisit sa période et peut compter les paniers avec un simple `COUNT(*)`. La vue enregistre la définition du calcul : une lecture ultérieure reflète les données visibles dans la transaction. Cette vue agrégée sert à la lecture. Le dernier ordre supprime l’objet de démonstration.

**Contrôle.** Le rapport retrouve **38 commandes et 613,27 € HT**. Le nom `sample_valid_orders` doit être libre avant d’exécuter le bloc.

### Exercice intermédiaire — Publier un bilan par client

Créez une vue nommée `v_customer_spending` qui donne une ligne par client inscrit, avec le nombre de commandes validées et le montant acheté. Interrogez la vue pour retrouver les clients sans achat. Supprimez la vue d’exercice après le contrôle.

**Pour vérifier.** La vue contient 100 clients, dont 20 avec une dépense nulle. La somme des dépenses est de 3 193,39 €.

### Exercice difficile — Limiter les écritures à travers deux vues

Dans une table de démonstration `offer_stock`, insérez une offre dont le prix vaut 2 € et le stock 3. Créez une vue modifiable `v_available_offers` filtrant les stocks positifs, puis une vue `v_budget_offers` basée sur la première qui filtre les prix jusqu’à 5 € inclus. Placez WITH CASCADED CHECK OPTION sur la seconde. Essayez séparément trois modifications via cette dernière vue.

**Pour vérifier.** Passer à 4 € réussit. Passer à 6 € échoue sur le filtre de prix. Mettre le stock à zéro échoue aussi, car le filtre de la vue sous-jacente est vérifié.

## 9. Procédures stockées et transactions — empêcher un double paiement

Une commande peut passer de « en attente » à « payée » si elle contient au moins une ligne. Le second appel doit signaler que la transition a déjà eu lieu. Exécutez ce bloc dans le client `mysql`, qui interprète la directive `DELIMITER`.

```sql
-- Le client mysql attend le délimiteur final pour transmettre toute la procédure au serveur.
DELIMITER //
CREATE PROCEDURE exemple_payer_commande(IN p_id INT, OUT p_modifiee INT)
BEGIN
    UPDATE orders AS c
    SET c.statut = 'payee'
    -- Vérifier le statut dans l’écriture elle-même pour qu’un second paiement touche zéro ligne.
    WHERE c.id = p_id AND c.statut = 'en_attente'
      -- Une seule ligne de commande suffit pour autoriser le paiement.
      AND EXISTS (
          SELECT 1 FROM order_items AS l WHERE l.commande_id = c.id
      );
    -- Transmettre immédiatement le nombre de commandes modifiées au paramètre de sortie.
    SET p_modifiee = ROW_COUNT();
END//
DELIMITER ;

START TRANSACTION;
CALL exemple_payer_commande(7, @premier);
-- Répéter l’appel dans la même transaction. Le premier appel a déjà changé le statut.
CALL exemple_payer_commande(7, @second);
SELECT @premier AS premier_paiement, @second AS second_paiement;
-- Annuler le paiement de démonstration avant de relire la commande.
ROLLBACK;

SELECT statut FROM orders WHERE id = 7;
DROP PROCEDURE exemple_payer_commande;
```

**Lecture du code.** Le statut est vérifié dans l’instruction qui le modifie. `EXISTS` s’arrête dès qu’une ligne de commande suffit à remplir la condition. `ROW_COUNT()` est lu immédiatement après l’écriture et transmis par le paramètre `OUT`. La procédure laisse à l’appelant le choix de valider ou d’annuler. Dans cet atelier, le stock est réservé avant le paiement.

**Contrôle.** Les appels renvoient **1 puis 0**. Après `ROLLBACK`, la commande 7 est à nouveau **en_attente**. Exécutez le bloc avec le nom de procédure de démonstration disponible.

### Exercice intermédiaire — Distinguer commande vide et second paiement

Avant le DROP du bloc d’exemple, testez la procédure sur trois cas dans une transaction : une nouvelle commande en attente sans ligne, la commande 7 avec ses lignes, puis un deuxième appel sur la commande 7. Capturez le paramètre de sortie après chaque appel, puis annulez les écritures.

**Pour vérifier.** Les trois appels renvoient 0, 1 et 0. Après annulation, la commande vide créée pour le test est absente et la commande 7 est en attente.

### Exercice difficile — Tester deux réservations concurrentes

Créez une table InnoDB de démonstration `reservation_stock` partagée par deux sessions, avec une seule pièce et un stock de 1. Écrivez une procédure qui réserve une unité par mise à jour conditionnelle et renvoie le nombre de lignes modifiées. Dans A, ouvrez une transaction, réservez et gardez le verrou. Faites la même demande depuis B. Testez deux scénarios en réinitialisant les données entre les essais.

**Pour vérifier.** Si A valide, B se débloque et obtient 0. Si A annule, B peut réserver et obtient 1. Après validation de B, le stock final vaut 0 dans les deux scénarios.

## 10. Index et optimisation — obtenir les cinq dernières ventes d’un client

Peut-on éviter de parcourir et de trier toutes les ventes pour lire cinq lignes ? Construisons 100 000 ventes de mesure dans une table temporaire, puis comparons deux plans pour la même requête.

```sql
CREATE TEMPORARY TABLE sample_sales (
    id INT PRIMARY KEY,
    client_id INT NOT NULL,
    date_vente DATE NOT NULL
) ENGINE=InnoDB;

-- Chaque client reçoit une vente pour chacune des 1 000 lignes du jeu initial.
INSERT INTO sample_sales (id, client_id, date_vente)
SELECT (cl.id - 1) * 1000 + l.id, cl.id,
       DATE_ADD('2024-01-01', INTERVAL (l.id - 1) DAY)
FROM customers AS cl CROSS JOIN order_items AS l;

-- Mesurer le parcours et le tri nécessaires avant la création de l’index.
EXPLAIN ANALYZE
SELECT id, date_vente FROM sample_sales
WHERE client_id = 42 ORDER BY date_vente DESC, id DESC LIMIT 5;

ALTER TABLE sample_sales
    -- La première clé isole le client. Les deux suivantes classent ses ventes dans l’ordre demandé.
    ADD INDEX idx_client_date (client_id, date_vente DESC, id DESC);

-- Rejouer la même recherche et comparer les lignes réellement lues sous Limit.
EXPLAIN ANALYZE
SELECT id, date_vente FROM sample_sales
WHERE client_id = 42 ORDER BY date_vente DESC, id DESC LIMIT 5;

-- Afficher les cinq identifiants pour contrôler le résultat du plan mesuré.
SELECT id, date_vente FROM sample_sales
WHERE client_id = 42 ORDER BY date_vente DESC, id DESC LIMIT 5;
DROP TEMPORARY TABLE sample_sales;
```

**Lecture du code.** Dans le premier plan, repérez le parcours, le filtre et le tri. L’index composé regroupe ensuite les ventes d’un client dans l’ordre demandé. Le serveur peut s’arrêter après les cinq premières entrées correspondantes. Comparez les lignes réellement lues par les opérateurs sous `Limit` ainsi que la présence du tri. La durée dépend du cache et de la machine.

**Contrôle.** Le résultat reste **42000, 41999, 41998, 41997, 41996**. C’est le travail nécessaire pour atteindre ces cinq ventes qui change.

### Exercice intermédiaire — Lire une plage dans un index composé

Conservez la table temporaire `sample_sales` de l’exemple jusqu’à la fin de votre mesure. Pour le client 42, cherchez les ventes du 11 au 20 janvier 2024 inclus. Comparez les plans avec et sans l’index composé à l’aide de EXPLAIN ANALYZE. Notez le nombre de lignes lues et la présence éventuelle d’un tri.

**Pour vérifier.** La requête retourne dix ventes, d’identifiants 41011 à 41020. La comparaison porte sur les opérateurs et les lignes réellement lues pour ce résultat.

### Exercice difficile — Comparer deux stratégies pour les cinq dernières ventes

Sur les 100 000 ventes de `sample_sales`, produisez les cinq dernières ventes de chacun des 100 clients. Comparez un classement par ROW_NUMBER partitionné par client avec une sous-requête LATERAL qui effectue une recherche ordonnée limitée à cinq lignes par client de `customers`. Relevez les boucles et les lignes des deux plans. Testez l’équivalence des résultats dans les deux sens.

**Pour vérifier.** Chaque stratégie fournit 500 couples client–vente, sans différence dans les deux sens. Pour le client 42, les cinq identifiants sont 42000 à 41996, du plus récent au plus ancien.

## 11. Documents JSON avec MySQL — relire et contrôler un ticket

Une caisse transmet ses articles sous forme de tableau JSON. Construisons le document de la commande 1, puis recalculons son montant comme le ferait l’application qui le reçoit.

```sql
WITH tickets AS (
    SELECT commande_id, JSON_OBJECT(
        -- Chaque article devient un objet. L’agrégation les rassemble en un tableau pour le ticket.
        'lignes', JSON_ARRAYAGG(JSON_OBJECT(
            'piece', piece_id, 'qte', quantite, 'prix', prix_unitaire
        ))
    ) AS document_ticket
    FROM order_items
    WHERE commande_id = 1
    GROUP BY commande_id
)
SELECT t.commande_id, COUNT(*) AS articles, SUM(j.qte) AS unites,
       SUM(j.qte * j.prix) AS montant_reconstitue
FROM tickets AS t
-- Le chemin parcourt chaque élément du tableau et produit une ligne SQL par article.
CROSS JOIN JSON_TABLE(t.document_ticket, '$.lignes[*]' COLUMNS (
    -- Exiger le champ quantité et le convertir en entier avant le calcul.
    qte INT PATH '$.qte' ERROR ON EMPTY ERROR ON ERROR,
    -- Lire le prix en décimal pour calculer en euros et centimes.
    prix DECIMAL(8,2) PATH '$.prix' ERROR ON EMPTY ERROR ON ERROR
)) AS j
GROUP BY t.commande_id;
```

**Lecture du code.** `JSON_ARRAYAGG` rassemble les articles dans le document. Le chemin `$.lignes[*]` les déplie à raison d’une ligne SQL par élément. `JSON_TABLE` extrait une quantité entière et un prix décimal. Les clauses d’erreur font échouer la lecture lorsqu’un champ requis est absent ou qu’une conversion provoque une erreur. La somme est indépendante de l’ordre des articles.

**Contrôle.** Le document redonne **4 articles, 14 unités et 19,60 € HT**. Comparez avec le chapitre 1, où les mêmes mesures proviennent directement du modèle relationnel.

### Exercice intermédiaire — Chercher une pièce dans des tickets JSON

Générez un ticket JSON par commande, puis cherchez les tickets qui contiennent la pièce 43 à l’aide de JSON_TABLE. Retournez un identifiant par ticket. Comparez leur liste avec une recherche sur la clé étrangère dans `order_items`.

**Pour vérifier.** La commande 1 figure dans les deux listes. Les deux différences d’ensembles sont vides et chaque identifiant retourné appartient à une commande de janvier.

### Exercice difficile — Détecter un ticket altéré sans modifier la vente

Gardez une copie JSON du ticket 1 dans une variable de session. Avec JSON_SET, augmentez de 1 € le prix de l’article dont l’identifiant de pièce vaut 4. Retrouvez cet article par son identifiant, quelle que soit sa position dans le tableau. Dépliez le ticket modifié avec JSON_TABLE et rapprochez chaque article de sa ligne relationnelle.

**Pour vérifier.** Le contrôle isole une seule différence, sur la pièce 4 achetée en deux unités. Le ticket passe de 19,60 € à 21,60 € et le total relationnel reste 19,60 €.

## 12. Challenge final — rapprocher le tableau de bord des ventes et du stock

Le responsable souhaite lire sur une même ligne le nombre de commandes validées, le CA, le panier moyen et le nombre de références en stock critique. Les ventes et les stocks ont des grains différents.

```sql
-- Ramener les lignes de vente à une ligne par commande validée.
WITH order_totals AS (
    SELECT c.id, COALESCE(SUM(l.quantite * l.prix_unitaire), 0) AS montant_ht
    FROM orders AS c
    LEFT JOIN order_items AS l ON l.commande_id = c.id
    WHERE c.statut IN ('payee', 'expediee')
    GROUP BY c.id
), sales AS (
    -- Compter ces paniers et cumuler leurs montants pour obtenir le bilan des ventes.
    SELECT COUNT(*) AS commandes, COALESCE(SUM(montant_ht), 0) AS ca_ht
    FROM order_totals
), inventory AS (
    -- Compter chaque référence de stock critique une fois, quelle que soit sa fréquence de vente.
    SELECT COUNT(*) AS references_critiques
    FROM parts WHERE stock BETWEEN 1 AND 9
)
SELECT v.commandes, v.ca_ht,
       -- Diviser le CA par le nombre de paniers. Une période sans commande donne une moyenne NULL.
       ROUND(v.ca_ht / NULLIF(v.commandes, 0), 2) AS panier_moyen_ht,
       i.references_critiques
-- Chaque bilan contient une seule ligne. Leur produit donne une ligne de tableau de bord.
FROM sales AS v CROSS JOIN inventory AS i;
```

**Lecture du code.** `order_totals` regroupe les lignes au niveau de la commande. `sales` ramène ces commandes à un bilan unique. `inventory` compte directement les références dont le stock vaut de 1 à 9 unités. Le `CROSS JOIN` assemble alors deux résultats d’une seule ligne. Joindre le stock aux lignes de vente avant de compter donnerait davantage de poids aux pièces les plus vendues.

**Contrôle.** Le tableau de bord doit afficher **191 commandes**, **3 193,39 € HT**, un **panier moyen de 16,72 € HT** et **10 références critiques**. Pour un contrôle indépendant, additionnez les six montants mensuels du chapitre 7 et rapprochez la somme du CA global.

### Exercice intermédiaire — Classer les clients qui contribuent au CA

À partir des ventes validées, classez les trois premiers clients par CA décroissant, puis par identifiant croissant en cas d’égalité. Ajoutez la part de chacun dans le CA de tous les clients. Calculez le dénominateur avant de limiter le classement aux trois premiers.

**Pour vérifier.** Les trois premiers sont les clients 6 (73,60 €), 46 (68,10 €) et 47 (61,10 €). Le dénominateur de chaque part vaut 3 193,39 €.

### Exercice difficile — Expliquer un écart de chiffre d’affaires

Un rapport valorise les ventes au prix catalogue courant. Un autre utilise le prix historique de la ligne. Sur les mêmes commandes validées, rapprochez ces montants par mois, de janvier à juin, avec zéro en mars. Ajoutez l’écart signé catalogue − historique et identifiez le mois qui explique la plus grande part de l’écart global.

**Pour vérifier.** Le total catalogue est de 3 250,10 € et le total historique de 3 193,39 €, soit +56,71 €. Février explique l’écart mensuel le plus élevé, +14,19 €.
