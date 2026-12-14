-- Module 6 · Jointures internes et externes
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice 36 · Facile · Mise en route 1/3
-- Joignez `orders` à `customers` pour afficher le numéro de chaque commande et le nom de son client. Vérifiez le nom obtenu pour la commande 1.


-- Exercice 37 · Facile · Mise en route 2/3
-- Pour la commande 1, joignez `order_items` à `parts` et affichez les quatre références et leurs quantités.


-- Exercice 38 · Facile · Mise en route 3/3
-- Rattachez les commandes aux clients 1 et 100 par une jointure externe. Gardez les deux clients dans le résultat et repérez celui dont le numéro de commande est NULL.


-- Intermédiaire

-- Exercice 39 · Intermédiaire
-- Identifier les clients n'ayant jamais commandé.


-- Exercice 40 · Intermédiaire
-- Identifier les pièces qui n'ont jamais été vendues.


-- Exercice 41 · Intermédiaire
-- Calculer le chiffre d'affaires par couleur.


-- Exercice 42 · Intermédiaire
-- Calculer le montant dépensé par chaque client, y compris ceux sans achat.


-- Difficile

-- Exercice 43 · Difficile
-- Comparer par agrégation conditionnelle les pièces vendues en janvier et en février, y compris celles vendues un seul des deux mois.


-- Exercice 44 · Difficile
-- Produire un bilan par client avec le nombre de commandes payées ou expédiées, le nombre de pièces achetées et le chiffre d'affaires. Conserver les clients sans achat et éviter de compter plusieurs fois une commande comportant plusieurs lignes.


-- Exercice 45 · Difficile
-- Identifier les pièces présentes en stock qui n'ont jamais été achetées dans une commande payée ou expédiée. Une pièce figurant uniquement dans des commandes annulées doit apparaître dans le résultat. Résoudre le problème avec `LEFT JOIN`, puis avec `NOT EXISTS`.


-- Exercice 46 · Difficile
-- Construire une matrice des villes et des couleurs de pièces à l'aide d'un `CROSS JOIN`, puis rattacher les ventes réelles avec des jointures externes. Afficher aussi les combinaisons ville-couleur sans vente, avec un chiffre d'affaires nul.

