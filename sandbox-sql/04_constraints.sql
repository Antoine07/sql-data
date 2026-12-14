-- Module 3 · Contraintes et intégrité des données
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Exercice 10
-- Interdire deux clients ayant la même adresse email.


-- Exercice 11
-- Interdire les quantités négatives ou nulles dans une commande.


-- Exercice 12
-- Interdire un prix négatif ou nul.


-- Exercice 13
-- Limiter les statuts à `en_attente`, `payee`, `expediee`, `annulee`.


-- Exercice 14
-- Empêcher l'ajout deux fois de la même pièce dans une commande avec un `UNIQUE` composite.


-- Exercice 15
-- Tester chaque contrainte en essayant d'insérer des données incorrectes.


-- Exercice 16
-- Comparer une clé UNIQUE sur une référence avec deux collations, utf8mb4_0900_as_cs puis utf8mb4_0900_ai_ci. Prédire les résultats pour BR-001 et br-001.


-- Exercice 17
-- Ajouter une contrainte `CHECK` imposant une quantité comprise entre 1 et 1 000 et un montant de ligne inférieur ou égal à 5 000 €. Tester les valeurs limites, les valeurs interdites et `NULL`.


-- Exercice 18
-- Empêcher la suppression d'une pièce déjà commandée, mais autoriser la suppression en cascade des lignes lorsqu'une commande est supprimée. Justifier les choix d'intégrité référentielle et tester les deux comportements dans une transaction annulée.

