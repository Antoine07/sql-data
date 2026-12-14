-- Module 12 · Challenge final
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice R10.1 · Facile · Mise en route 1/3
-- Comptez les commandes payées ou expédiées. Ce nombre servira de dénominateur au panier moyen.


-- Exercice R10.2 · Facile · Mise en route 2/3
-- Pour la commande 1, additionnez les quantités multipliées par les prix unitaires historiques. Quel est son montant HT ?


-- Exercice R10.3 · Facile · Mise en route 3/3
-- Comptez les références en stock critique, de 1 à 9 unités incluses. Gardez cette valeur pour contrôler le tableau de bord.


-- Intermédiaire

-- Exercice 80-P · Intermédiaire
-- Préparez le bilan de janvier. Calculez d’abord un montant HT par commande validée, puis le nombre de paniers, leur somme et leur moyenne. Rapprochez le résultat de 38 commandes et de 613,27 € HT avant de construire le tableau de bord complet.


-- Difficile

-- Exercice 80 · Difficile
-- Réalisez le tableau de bord du LEGO Store en répondant aux dix questions suivantes.
--
-- 1. Créer les quatre tables et leurs contraintes.
-- 2. Calculer le chiffre d'affaires mensuel.
-- 3. Identifier les dix pièces les plus vendues.
-- 4. Identifier les clients les plus rentables en termes de chiffre d'affaires.
-- 5. Identifier les pièces jamais vendues.
-- 6. Calculer la contribution de chaque couleur au chiffre d'affaires.
-- 7. Créer une vue de synthèse commerciale.
-- 8. Créer une procédure sécurisée de gestion des stocks.
-- 9. Optimiser une requête et justifier le choix de l'index.
-- 10. Tester les contraintes et les procédures.


-- Exercice 81 · Difficile
-- Segmenter les clients en quatre groupes selon le montant de leurs achats avec `NTILE(4)`, en isolant les clients sans achat. Créer une vue de segmentation commerciale.


-- Exercice 82 · Difficile
-- Créer une procédure de validation d'une commande qui refuse les commandes vides ou déjà traitées. Tester les transitions de statut, l'atomicité et l'absence de double déduction du stock déjà réservé.


-- Exercice 83 · Difficile
-- Produire un rapport d'optimisation : sélectionner une requête analytique complexe, établir un plan d'exécution initial, tester deux stratégies d'optimisation et vérifier que les résultats restent identiques.

