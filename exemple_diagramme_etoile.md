Le **schéma en étoile (Star Schema)** est une manière d'organiser les données dans une base de données pour faciliter les analyses statistiques et les requêtes SQL.

Le schéma en étoile reste un modèle relationnel utilisant des clés primaires et étrangères.

**L'idée fondamentale à retenir :** les faits représentent ce que l'on mesure, les dimensions représentent les différents axes selon lesquels on souhaite effectuer cette mesure.

Il repose sur deux types de tables :

- **Table de faits** : contient les événements et les mesures numériques (ventes, quantités, montants).
- **Tables de dimensions** : contiennent les informations descriptives (produits, clients, dates).

## **1. Exemple : un magasin de LEGO**

La table de faits est au centre et toutes les dimensions sont directement reliées à celle-ci.

## **2. Les données**

**dim_produit**

| id | nom        | couleur |
| -- | ---------- | ------- |
| 1  | Brique 2×4 | Rouge   |
| 2  | Brique 2×2 | Bleue   |

**dim_client**

| id | nom   | ville |
| -- | ----- | ----- |
| 1  | Alice | Paris |
| 2  | Bob   | Lyon  |

**dim_date**

| id | date       | annee |
| -- | ---------- | ----- |
| 1  | 2026-12-15 | 2026  |
| 2  | 2026-12-16 | 2026  |

**fact_ventes**

| id | produit_id | client_id | date_id | quantite | montant |
| -- | ---------- | --------- | ------- | -------- | ------- |
| 1  | 1          | 1         | 1       | 10       | 20 €    |
| 2  | 2          | 2         | 1       | 5        | 15 €    |
| 3  | 1          | 2         | 2       | 20       | 40 €    |

Chaque ligne de la table de faits représente ici une ligne de vente. C'est ce qu'on appelle la **granularité**.

## **3. Exemple de requête SQL**

Calculer le chiffre d'affaires par couleur de LEGO.

```
SELECT
    p.couleur,
    SUM(v.montant) AS ca
FROM fact_ventes AS v
JOIN dim_produit AS p
    ON p.id = v.produit_id
GROUP BY p.couleur;
```

**Résultat :**

Rouge

60 €

Bleue

15 €

On pourrait tout aussi facilement calculer le chiffre d'affaires par ville, par client, par année ou croiser plusieurs dimensions.

## **4. Quelle différence avec une base relationnelle classique ?**

| Modèle transactionnel (OLTP)   | Schéma en étoile (OLAP)          |
| ------------------------------ | -------------------------------- |
| Enregistrer une commande       | Analyser les ventes              |
| Modifier un stock              | Calculer le chiffre d'affaires   |
| Gérer les clients              | Comparer les villes              |
| Normalisation des données      | Dimensions souvent dénormalisées |
| Optimisé pour les transactions | Optimisé pour les analyses       |

On construit un **schéma en étoile pour transformer une base de données métier en une base de données orientée vers l'analyse et la prise de décision.**

## **1. Deux objectifs différents**

Une base de données classique est conçue pour faire fonctionner une application :

- Enregistrer une commande.
- Modifier un produit.
- Mettre à jour un stock.
- Créer un client.

Un Data Warehouse est conçu pour répondre à des questions :

- Quel est le chiffre d'affaires par mois ?
- Quels sont les produits les plus rentables ?
- Quelles régions génèrent le plus de ventes ?
- Comment évoluent les ventes dans le temps ?

## **2. Séparer ce que l'on mesure de ce que l'on observe**

Le schéma en étoile repose sur une idée fondamentale : **une même mesure peut être analysée suivant plusieurs axes.**

On peut combiner librement ces dimensions pour étudier un même phénomène économique.

Par exemple, le chiffre d'affaires des LEGO rouges, à Paris, en décembre.

## **3. Faciliter l'exploration des données**

Voici une simulation du principe d'un outil de BI connecté à un schéma en étoile.

Choisir une dimension d'analyse

VilleCouleurMois

# **930 €**

Chiffre d'affaires total

Paris

600 €

Lyon

330 €

Requête SQL correspondante

SELECT d.ville, SUM(f.montant) AS ca\
FROM fact_ventes f\
JOIN dim_magasin d\
&#x20; ON d.id = f.magasin_id\
GROUP BY d.ville;

Les données ne changent pas, seul l'angle d'analyse change.

## **4. Les grands intérêts du modèle**

- Simplifier les requêtes analytiques.
- Faciliter les agrégations et les croisements de dimensions.
- Favoriser les performances analytiques sur de gros volumes.
- Faciliter l'intégration avec Power BI ou Tableau.
- Consolider des données provenant de plusieurs sources.
- Séparer l'activité opérationnelle de l'activité analytique.

**Philosophiquement, le schéma en étoile est un modèle multidimensionnel de la réalité métier.** La table de faits représente le phénomène étudié et les dimensions représentent les différents points de vue depuis lesquels on peut l'observer.