-- Module 2 · Introduction et révisions SQL
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice 1 · Facile · Mise en route 1/3
-- Afficher toutes les pièces LEGO rouges.


-- Exercice 2 · Facile · Mise en route 2/3
-- Trouver les pièces dont le prix est compris entre 0,10 € et 0,50 €.


-- Exercice 3 · Facile · Mise en route 3/3
-- Affichez les cinq pièces les plus chères. À prix égal, utilisez l’identifiant croissant pour obtenir un classement stable.


-- Intermédiaire

-- Exercice 4 · Intermédiaire
-- Pour chaque couleur du catalogue, comptez les références disponibles et les références en rupture. Gardez une ligne par couleur et vérifiez que les deux catégories couvrent le catalogue.


-- Exercice 5 · Intermédiaire
-- Affichez les références en rupture et calculez, pour chacune, le coût d’un réassort de dix unités au prix catalogue. Triez par coût décroissant puis par référence.


-- Exercice 6 · Intermédiaire
-- Augmenter de 10 % le prix des pièces bleues.


-- Exercice 7 · Intermédiaire
-- Rechercher les pièces dont le nom contient « brique » ou « plaque », indépendamment de la casse, dont le stock est inférieur à 20 et dont le prix est compris entre 0,10 € et 2 €. Trier par stock croissant puis prix décroissant.


-- Difficile

-- Exercice 8 · Difficile
-- Afficher la deuxième page du catalogue, avec dix pièces par page. Garantir un ordre déterministe même lorsque plusieurs pièces ont le même prix. Utiliser `LIMIT` et `OFFSET`.


-- Exercice 9 · Difficile
-- Dans une transaction, augmenter de 15 % le prix des pièces rouges dont le stock est inférieur à 10. Vérifier les lignes modifiées avec un SELECT dans la même transaction, puis annuler la modification avec `ROLLBACK`.

