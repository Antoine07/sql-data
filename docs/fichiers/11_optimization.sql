-- Module 10 · Index et optimisation
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice R9.1 · Facile · Mise en route 1/3
-- Retrouvez BR-001 par sa référence dans `parts`. Quelles colonnes faut-il lire pour afficher son prix et son stock ?


-- Exercice R9.2 · Facile · Mise en route 2/3
-- Utilisez `SHOW INDEX FROM parts` pour identifier l’index portant sur la référence. Lisez la colonne `Non_unique` : quelle valeur signale une clé unique ?


-- Exercice R9.3 · Facile · Mise en route 3/3
-- Préfixez la recherche de BR-001 par `EXPLAIN FORMAT=TRADITIONAL`. Relevez le nom dans la colonne `key` et comparez-le à la liste des index.


-- Intermédiaire

-- Exercice 71 · Intermédiaire
-- Générer 100 000 pièces dans une table de mesure par produit cartésien de chiffres. Produire exactement 100 références Or.


-- Exercice 72 · Intermédiaire
-- Mesurer le temps d'une recherche par couleur.


-- Exercice 73 · Intermédiaire
-- Créer un index sur la couleur et comparer les plans.


-- Exercice 74 · Intermédiaire
-- Créer un index composite sur `client_id` et `date_commande`.


-- Exercice 75 · Intermédiaire
-- Comparer une requête utilisant `EXTRACT` dans le `WHERE` avec une recherche par intervalle de dates.


-- Exercice 76 · Intermédiaire
-- Expliquer pourquoi MySQL peut préférer un parcours séquentiel malgré la présence d'un index.


-- Difficile

-- Exercice 77 · Difficile
-- Générer 100 000 commandes. Comparer EXPLAIN ANALYZE sans index, avec un index client puis avec (client_id, date_commande DESC, id DESC) pour les dix dernières commandes d’un client. Actualiser les statistiques avec ANALYZE TABLE.


-- Exercice 78 · Difficile
-- Comparer (date_commande, id) à (statut, date_commande, id) pour retrouver les dix commandes en attente les plus anciennes. Relever les lignes parcourues.


-- Exercice 79 · Difficile
-- Optimiser le bilan client de l'exercice 52 sur un volume important. Observer les types de jointure, les lignes estimées et réelles, les boucles par opérateur et le coût de l'agrégation. Tester des index sur les clés étrangères et justifier les changements réellement utiles.

