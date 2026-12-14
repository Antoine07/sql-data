-- Module 6 · Jointures internes et externes
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Exercice 36
-- Afficher les commandes avec le nom du client.


-- Exercice 37
-- Afficher le détail des pièces de chaque commande.


-- Exercice 38
-- Afficher tous les clients, même ceux sans commande.


-- Exercice 39
-- Identifier les clients n'ayant jamais commandé.


-- Exercice 40
-- Identifier les pièces qui n'ont jamais été vendues.


-- Exercice 41
-- Calculer le chiffre d'affaires par couleur.


-- Exercice 42
-- Calculer le montant dépensé par chaque client, y compris ceux sans achat.


-- Exercice 43
-- Comparer par agrégation conditionnelle les pièces vendues en janvier et en février, y compris celles vendues un seul des deux mois.


-- Exercice 44
-- Produire un bilan par client avec le nombre de commandes payées ou expédiées, le nombre de pièces achetées et le chiffre d'affaires. Conserver les clients sans achat et éviter de compter plusieurs fois une commande comportant plusieurs lignes.


-- Exercice 45
-- Identifier les pièces présentes en stock qui n'ont jamais été achetées dans une commande payée ou expédiée. Une pièce figurant uniquement dans des commandes annulées doit apparaître dans le résultat. Résoudre le problème avec `LEFT JOIN`, puis avec `NOT EXISTS`.


-- Exercice 46
-- Construire une matrice des villes et des couleurs de pièces à l'aide d'un `CROSS JOIN`, puis rattacher les ventes réelles avec des jointures externes. Afficher aussi les combinaisons ville-couleur sans vente, avec un chiffre d'affaires nul.

