-- Module 11 · Documents JSON avec MySQL
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Exercice 87
-- Construire le ticket JSON de la commande 1 depuis MySQL. Déplier les lignes par JSON_TABLE et rapprocher le montant du total relationnel.


-- Exercice 88
-- Dans MySQL, stocker un document JSON par commande avec son client, son statut et ses lignes. Exposer le client dans une colonne générée indexée. Pour le client 42, comparer avec EXPLAIN ANALYZE un parcours de table et le plan choisi avec l’index disponible. Vérifier les identifiants retournés.


-- Exercice 89
-- Sur la copie documentaire de la commande 7, appliquer deux fois la transition en_attente → payee avec JSON_SET et un prédicat sur l’ancien statut. Relever ROW_COUNT() après chaque tentative, puis annuler la transaction. Expliquer comment inclure une écriture du stock dans la même transaction si la règle métier l’exige.

