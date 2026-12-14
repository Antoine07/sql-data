-- Module 10 · Index et optimisation
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Exercice 71
-- Générer 100 000 pièces dans une table de mesure par produit cartésien de chiffres. Produire exactement 100 références Or.


-- Exercice 72
-- Mesurer le temps d'une recherche par couleur.


-- Exercice 73
-- Créer un index sur la couleur et comparer les plans.


-- Exercice 74
-- Créer un index composite sur `client_id` et `date_commande`.


-- Exercice 75
-- Comparer une requête utilisant `EXTRACT` dans le `WHERE` avec une recherche par intervalle de dates.


-- Exercice 76
-- Expliquer pourquoi MySQL peut préférer un parcours séquentiel malgré la présence d'un index.


-- Exercice 77
-- Générer 100 000 commandes. Comparer EXPLAIN ANALYZE sans index, avec un index client puis avec (client_id, date_commande DESC, id DESC) pour les dix dernières commandes d’un client. Actualiser les statistiques avec ANALYZE TABLE.


-- Exercice 78
-- Comparer (date_commande, id) à (statut, date_commande, id) pour retrouver les dix commandes en attente les plus anciennes. Relever les lignes parcourues.


-- Exercice 79
-- Optimiser le bilan client de l'exercice 52 sur un volume important. Observer les types de jointure, les lignes estimées et réelles, les boucles par opérateur et le coût de l'agrégation. Tester des index sur les clés étrangères et justifier les changements réellement utiles.

