-- Module 5 · Agrégations et statistiques
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice 27 · Facile · Mise en route 1/3
-- Compter le nombre de références par couleur.


-- Exercice 28 · Facile · Mise en route 2/3
-- Calculer le prix moyen des pièces par couleur.


-- Exercice 29 · Facile · Mise en route 3/3
-- Calculer la valeur totale du stock.


-- Intermédiaire

-- Exercice 30 · Intermédiaire
-- Par couleur, comptez les références et additionnez les unités disponibles. Gardez uniquement les couleurs ayant plus de cinq références avec HAVING, puis triez par stock total décroissant.


-- Exercice 31 · Intermédiaire
-- Calculer le montant total de chaque commande depuis ses lignes.


-- Exercice 32 · Intermédiaire
-- Calculer l'écart-type des prix par couleur.


-- Difficile

-- Exercice 33 · Difficile
-- Calculer, par couleur, le prix moyen simple et le prix moyen pondéré par le stock. Utiliser `NULLIF` pour éviter la division par zéro. Expliquer pourquoi les deux moyennes peuvent être différentes.


-- Exercice 34 · Difficile
-- Calculer, par mois, le nombre total de commandes, le nombre de commandes payées ou expédiées, le nombre d'annulations et le taux d'annulation. Utiliser des agrégations conditionnelles avec `CASE WHEN`.


-- Exercice 35 · Difficile
-- Calculer, par couleur, la moyenne, l'écart-type échantillonnal et le coefficient de variation des prix. Ne conserver que les couleurs ayant au moins trois références et les classer par dispersion relative décroissante.

