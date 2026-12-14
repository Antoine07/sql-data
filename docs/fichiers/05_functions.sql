-- Module 4 · Fonctions SQL
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice 19 · Facile · Mise en route 1/3
-- Normaliser les noms des couleurs en minuscules.


-- Exercice 20 · Facile · Mise en route 2/3
-- Calculer le prix TTC à partir du prix HT avec une TVA de 20 %.


-- Exercice 21 · Facile · Mise en route 3/3
-- Extraire le mois et l'année de chaque commande.


-- Intermédiaire

-- Exercice 22 · Intermédiaire
-- Calculez la valeur du stock de chaque pièce et le TTC correspondant avec une TVA de 20 %. Classez les cinq références qui immobilisent le plus de valeur HT, avec un tri stable.


-- Exercice 23 · Intermédiaire
-- Classer les pièces selon leur niveau de stock.


-- Exercice 24 · Intermédiaire
-- Construire un libellé catalogue normalisé sous la forme `BR-001 - Brique rouge`, en combinant `TRIM`, `UPPER`, `LOWER` et `CONCAT`.


-- Difficile

-- Exercice 25 · Difficile
-- Calculer le prix promotionnel HT et TTC de chaque pièce : remise de 5 % pour un stock de 100 à 199 unités, de 15 % à partir de 200 unités, aucune remise autrement. Arrondir les montants à deux décimales. Variante en caisse : pour trois pièces à 4 € HT, calculez le montant net par vente sous le nom `net_amount`. Utilisez les trois lignes de `sales` du chapitre (remises NULL, 0.00 et 0.25). Une remise absente laisse le prix inchangé. Expliquez pourquoi remplacer le montant final manquant par zéro rendrait la vente gratuite.


-- Exercice 26 · Difficile
-- Calculer l'ancienneté en jours de chaque commande. Attribuer une priorité « urgente » aux commandes en attente depuis plus de sept jours, « à traiter » aux autres commandes en attente et « clôturée » aux commandes payées, expédiées ou annulées pour les besoins de cet exercice.

