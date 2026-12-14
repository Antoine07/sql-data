-- Module 11 · Documents JSON avec MySQL
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice R12.1 · Facile · Mise en route 1/3
-- Avec `JSON_OBJECT`, fabriquez dans un SELECT le document d’un article contenant la pièce 4 et la quantité 2, sous les clés `piece` et `qte`.


-- Exercice R12.2 · Facile · Mise en route 2/3
-- Avec `JSON_EXTRACT`, lisez la quantité dans le document `{"piece":4,"qte":2}`. Quel chemin JSON faut-il utiliser ?


-- Exercice R12.3 · Facile · Mise en route 3/3
-- Dans le ticket `{"lignes":[{"qte":2},{"qte":5}]}`, utilisez `JSON_LENGTH` sur le chemin `$.lignes` pour compter les articles. Expliquez pourquoi vous obtenez 2 alors que le ticket contient 7 unités.


-- Intermédiaire

-- Exercice 87 · Intermédiaire
-- Construire le ticket JSON de la commande 1 depuis MySQL. Déplier les lignes par JSON_TABLE et rapprocher le montant du total relationnel.


-- Difficile

-- Exercice 88 · Difficile
-- Dans MySQL, stocker un document JSON par commande avec son client, son statut et ses lignes. Exposer le client dans une colonne générée indexée. Pour le client 42, comparer avec EXPLAIN ANALYZE un parcours de table et le plan choisi avec l’index disponible. Vérifier les identifiants retournés.


-- Exercice 89 · Difficile
-- Sur la copie documentaire de la commande 7, appliquer deux fois la transition en_attente → payee avec JSON_SET et un prédicat sur l’ancien statut. Relever ROW_COUNT() après chaque tentative, puis annuler la transaction. Expliquer comment inclure une écriture du stock dans la même transaction si la règle métier l’exige.

