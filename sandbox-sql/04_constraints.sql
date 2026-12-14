-- Module 3 · Contraintes et intégrité des données
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice 10 · Facile · Mise en route 1/3
-- Consultez la définition de `customers`. Repérez la contrainte qui interdit deux clients avec le même email et écrivez la clause correspondante.


-- Exercice 11 · Facile · Mise en route 2/3
-- Dans la définition de `order_items`, repérez le contrôle sur la quantité. Parmi −1, 0 et 1, quelle valeur respecte cette règle ?


-- Exercice 12 · Facile · Mise en route 3/3
-- Lisez la définition de `parts`. Quelles clauses imposent un prix renseigné et strictement positif ? Donnez un exemple de prix accepté.


-- Intermédiaire

-- Exercice 13 · Intermédiaire
-- Limiter les statuts à `en_attente`, `payee`, `expediee`, `annulee`.


-- Exercice 14 · Intermédiaire
-- Empêcher l'ajout deux fois de la même pièce dans une commande avec un `UNIQUE` composite.


-- Exercice 15 · Intermédiaire
-- Tester chaque contrainte en essayant d'insérer des données incorrectes.


-- Difficile

-- Exercice 16 · Difficile
-- Comparer une clé UNIQUE sur une référence avec deux collations, utf8mb4_0900_as_cs puis utf8mb4_0900_ai_ci. Prédire les résultats pour BR-001 et br-001.


-- Exercice 17 · Difficile
-- Ajouter une contrainte `CHECK` imposant une quantité comprise entre 1 et 1 000 et un montant de ligne inférieur ou égal à 5 000 €. Tester les valeurs limites, les valeurs interdites et `NULL`.


-- Exercice 18 · Difficile
-- Empêcher la suppression d'une pièce déjà commandée, mais autoriser la suppression en cascade des lignes lorsqu'une commande est supprimée. Justifier les choix d'intégrité référentielle et tester les deux comportements dans une transaction annulée.

