Le **schéma en flocon de neige (Snowflake Schema)** est une variante du schéma en étoile dans laquelle les tables de dimensions sont elles-mêmes normalisées en plusieurs tables.

## **1. Étoile vs flocon**

### **Schéma en étoile**

### **Schéma en flocon**

Faits

Dimensions

Sous-dimensions

## **2. Exemple ultra simple avec les LEGO**

Dans le modèle en étoile, on répète les catégories.

**dim_produit**

| id | nom          | categorie   |
| -- | ------------ | ----------- |
| 1  | Brique rouge | Briques     |
| 2  | Brique bleue | Briques     |
| 3  | Roue noire   | Accessoires |

Dans le modèle en flocon, on sépare les informations.

**dim_produit**

| id | nom          | categorie_id |
| -- | ------------ | ------------ |
| 1  | Brique rouge | 1            |
| 2  | Brique bleue | 1            |
| 3  | Roue noire   | 2            |

**dim_categorie**

| id | nom         |
| -- | ----------- |
| 1  | Briques     |
| 2  | Accessoires |

## **3. Conséquence en SQL**

Pour calculer le chiffre d'affaires par catégorie :

**Étoile : une jointure**

```
SELECT p.categorie, SUM(v.montant) AS ca
FROM fact_ventes v
JOIN dim_produit p ON p.id = v.produit_id
GROUP BY p.categorie;
```

**Flocon : deux jointures**

```
SELECT c.nom, SUM(v.montant) AS ca
FROM fact_ventes v
JOIN dim_produit p ON p.id = v.produit_id
JOIN dim_categorie c ON c.id = p.categorie_id
GROUP BY c.nom;
```

## **4. Avantages et inconvénients**

| Étoile                 | Flocon                         |
| ---------------------- | ------------------------------ |
| Dénormalisé            | Normalisé                      |
| Moins de jointures     | Plus de jointures              |
| Redondance des données | Moins de redondance            |
| Requêtes plus simples  | Requêtes plus complexes        |
| Dimensions à un niveau | Dimensions à plusieurs niveaux |

**En résumé :** le flocon est une étoile dont les branches se ramifient.

