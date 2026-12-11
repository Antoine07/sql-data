-- Module 9 · Index et optimisation
-- Écrivez ici vos solutions. Lancez les blocs de modification dans une transaction.

-- Exercice 71
-- Générer 100 000 pièces avec `generate_series()`.


-- Exercice 72
-- Mesurer le temps d'une recherche par couleur.


-- Exercice 73
-- Créer un index sur la couleur et comparer les plans.


-- Exercice 74
-- Créer un index composite sur `client_id` et `date_commande`.


-- Exercice 75
-- Comparer une requête utilisant `EXTRACT` dans le `WHERE` avec une recherche par intervalle de dates.


-- Exercice 76
-- Expliquer pourquoi PostgreSQL peut préférer un parcours séquentiel malgré la présence d'un index.


-- Exercice 77
-- Générer 100 000 commandes avec des dates et des statuts variés. Comparer `EXPLAIN (ANALYZE, BUFFERS)` sans index, avec un index sur `client_id`, puis avec un index composite `(client_id, date_commande)` pour rechercher les dix dernières commandes d'un client. Exécuter `ANALYZE` après le chargement.


-- Exercice 78
-- Créer un index partiel sur les commandes en attente, puis mesurer son intérêt pour retrouver les commandes à traiter les plus anciennes. Comparer le plan et la taille de l'index avec un index complet.


-- Exercice 79
-- Optimiser le bilan client de l'exercice 52 sur un volume important. Observer les types de jointure, les lignes estimées et réelles, les lectures de blocs et le coût de l'agrégation. Tester des index sur les clés étrangères et justifier les changements réellement utiles.

