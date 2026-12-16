# Formation MySQL — LEGO Store

**Durée :** 2 jours, dont 2 heures d'interrogation individuelle en fin de deuxième journée.  
**Prérequis :** bases du SQL ; MySQL 8.0.16 ou supérieur.  
**Fil conducteur :** gérer les clients, les commandes, les pièces LEGO et les stocks d'un magasin.

## Objectifs pédagogiques

- Comprendre le modèle relationnel et les contraintes d'intégrité.
- Interroger et agréger des données provenant de plusieurs tables.
- Structurer des requêtes avec les CTE et les vues.
- Programmer des procédures stockées et sécuriser les opérations par des transactions.
- Découvrir le modèle documentaire avec JSON dans MySQL.
- Modéliser des faits en étoile, interpréter un plan SQL et optimiser une décision sous contrainte.

Utilise le fichier example_exercices.md pour des exemple d'exercice

Et utilise example_cours.md pour des exemples de cours et d'illustration

## Organisation pédagogique

Les cartes de cours précèdent les exercices progressifs. Les chapitres 3 à 10 se terminent par deux challenges supplémentaires. Le chapitre 11 comprend quatre cartes de cours, six exercices progressifs et deux challenges. Les indices et les résultats de contrôle permettent de vérifier une proposition SQL.

Le code est en anglaise nom des tables, variables fonctions. Le cours est en français.

Le ryhtme des slides cours et exemple commenté, 3 ou 4 slides de cours suivi d'exercices détaillés, si des commandes SQL sont nécessaires elles sont indiquées sous l'énoncé de l'exercice dans des parties de code bien indenté.  

## Jour 1 — Matin : modèle relationnel et fondamentaux

### 1. Introduction au modèle relationnel

- **Slide 1 :** relations, lignes, colonnes, types de données et cardinalités.
- **Slide 2 :** structure des quatre tables : `customers`, `orders`, `pieces`, `order_items`. Avec schéma UML diagramme de classe.
- **Slide 3 :** exemple d'une commande LEGO contenant plusieurs pièces, rôle de la table intermédiaire et du prix unitaire historique.

- **Slide 4**: si besoin pour expliciter une notions délicate qui ne tiendrait pas sur les précédente slide 

- **Exercices :** identifier les clés primaires ; expliquer la relation client/commande ; justifier la table `order_items` et le prix historique.

### 2. Rappels SQL

- **Slide 1 :** création et manipulation des données (`CREATE TABLE`, `INSERT`, `UPDATE`, `DELETE`).
- **Slide 2 :** sélection, filtrage et tri (`SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `DISTINCT`).
- **Slide 3 :** exemple : sélectionner les pièces LEGO disponibles à un prix donné.
- **Exercices :** afficher noms et prix ; filtrer les stocks ; retrouver les trois pièces disponibles les moins chères.

### 3. Clés et contraintes

- **Slide 1 :** clés primaires, étrangères et intégrité référentielle.
- **Slide 2 :** `UNIQUE`, `CHECK`, `NOT NULL`, `DEFAULT`.
- **Slide 3 :** empêcher une quantité négative ou nulle et les doublons commande/pièce.
- **Exercices :** provoquer un doublon de clé primaire ; utiliser un client inexistant ; identifier les violations de `CHECK` et `UNIQUE`.

### 4. Agrégations

- **Slide 1 :** `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`.
- **Slide 2 :** `GROUP BY`, différence entre `WHERE` et `HAVING`.
- **Slide 3 :** calculer le montant d'une commande à partir de ses lignes (`SUM(quantite * unit_price)`).
- **Exercices :** compter les références ; calculer le prix moyen ; afficher les commandes dont le montant atteint 30 €.

## Jour 1 — Après-midi : requêtes avancées

### 5. Jointures

- **Slide 1 :** principe des jointures et correspondance entre clés.
- **Slide 2 :** `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `CROSS JOIN` ; rôle de `ON`.
- **Slide 3 :** associer les commandes aux clients, y compris les clients sans commande.
- **Exercices :** afficher les commandes et leurs clients ; afficher les pièces d'une commande ; compter les commandes de tous les clients.

### 6. CTE (Common Table Expressions)

- **Slide 1 :** décomposer une requête avec `WITH ... AS`.
- **Slide 2 :** `UNION`, `UNION ALL` et plusieurs CTE.
- **Slide 3 :** exemple minimal de `WITH RECURSIVE` pour générer les nombres de 1 à 5.
- **Exercices :** sélectionner les pièces en stock via une CTE ; comparer `UNION` et `UNION ALL` ; générer les nombres de 1 à 10 et leurs carrés.

### 7. Vues SQL

- **Slide 1 :** différence entre table, CTE et vue.
- **Slide 2 :** `CREATE VIEW`, `CREATE OR REPLACE VIEW` et interrogation d'une vue.
- **Slide 3 :** créer une vue réutilisable des montants des commandes.
- **Exercices :** créer une vue du catalogue disponible ; filtrer cette vue ; créer une vue des montants de toutes les commandes, y compris celles sans ligne.

### Synthèse après les vues

1. **Clients au-dessus de la moyenne :** calculer le montant payé par chaque client, y compris ceux sans achat payé, puis sélectionner les clients dépassant la moyenne. Utiliser deux CTE, des jointures et des agrégations.
2. **Contribution au chiffre d'affaires :** calculer le chiffre d'affaires payé de chaque pièce, y compris les pièces non vendues, puis sa part dans le chiffre d'affaires total. Utiliser deux CTE, `CROSS JOIN`, `COALESCE` et `NULLIF`.

## Jour 2 — Matin : programmation et transactions

### 8. Procédures stockées

- **Slide 1 :** `CREATE PROCEDURE`, `DELIMITER`, `BEGIN ... END`, `CALL`.
- **Slide 2 :** paramètres `IN`, `OUT`, variables et `SET` ; exemple d'une procédure qui double un nombre.
- **Slide 3 :** procédure recevant un identifiant de commande et retournant son montant.
- **Exercices :** tripler un nombre ; retourner le prix d'une pièce ; calculer le total d'une commande via `OUT`.

### 9. Transactions, atomicité et exceptions

- **Slide 1 :** propriétés ACID, avec un accent sur l'atomicité : tout ou rien.
- **Slide 2 :** `START TRANSACTION` (ou `BEGIN` hors procédure), `COMMIT`, `ROLLBACK`.
- **Slide 3 :** gestion des erreurs avec `DECLARE EXIT HANDLER FOR SQLEXCEPTION` ; exemple de deux insertions avec une clé primaire identique et annulation de la transaction.
- **Exercices :** modifier un stock puis annuler ; insérer une pièce puis valider ; provoquer une exception dans une procédure et vérifier que la première insertion a été annulée.

## Jour 2 — Après-midi : JSON, optimisation et évaluation

### 10. Introduction au modèle documentaire dans MySQL

- **Slide 1 :** différences entre le modèle relationnel et le modèle documentaire ; documents JSON de pièces LEGO aux propriétés différentes.
- **Slide 2 :** type `JSON`, extraction avec `->>` et modification avec `JSON_SET`.
- **Slide 3 :** tableaux JSON, recherche avec `JSON_CONTAINS` et ajout avec `JSON_ARRAY_APPEND`.
- **Exercices :** afficher le type des pièces ; rechercher les briques rouges ; modifier un document et rechercher un élément ajouté dans un tableau JSON.

MySQL reste un SGBD relationnel : ce chapitre aborde la manipulation SQL de documents JSON selon une approche NoSQL.

### 11. Optimisation SQL et analyse de données

- Construction du modèle en étoile dans Adminer et calcul du chiffre d’affaires mensuel par couleur et par ville. Identifier le grain et contrôler la cardinalité des jointures.
- Mesure de la sélectivité sur 10 000 commandes simulées et comparaison des plans avant et après ajout d’un index composite.
- Deux challenges sur l’indépendance statistique et la maximisation d’un score sous contraintes de budget et de stock.
- [Cours et exercices](docs/optimisation-data.html) · [Corrigé de l’étoile](docs/atelier/optimisation-data.sql)

### Interrogation individuelle — 2 heures

| Partie | Barème |
|---|---:|
| Modèle relationnel, clés et contraintes | 4 pts |
| Agrégations et jointures | 5 pts |
| CTE et vues | 4 pts |
| Procédures, transactions et atomicité | 5 pts |
| JSON et approche documentaire | 2 pts |
| **Total** | **20 pts** |

Évaluation théorique et pratique sur la base LEGO Store. Rendu : un fichier SQL commenté. Le niveau reste accessible et intermédiaire ; aucune nouvelle requête difficile.

## Supports

- Onze chapitres de cours accessibles depuis le [parcours](docs/index.html).
- Script d'initialisation MySQL : quatre tables relationnelles et une table JSON dédiée.
- Exercices progressifs et deux challenges en fin de chacun des chapitres 3 à 11.
- Corrigés SQL et sujet d'interrogation séparé.

Le barème sur 20 est une proposition. Aucun horaire n'est imposé en dehors de la durée de l'interrogation.
