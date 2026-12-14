-- Module 9 · Procédures stockées et transactions
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice R8.1 · Facile · Mise en route 1/3
-- Lisez le statut de la commande 7 dans `orders`. Pourrait-elle encore recevoir un article selon les règles de réservation du magasin ?


-- Exercice R8.2 · Facile · Mise en route 2/3
-- Lisez le stock de BR-001. Dans un SELECT, calculez le stock théorique après le retrait d’une unité.


-- Exercice R8.3 · Facile · Mise en route 3/3
-- Ouvrez une transaction, ajoutez une unité au stock de BR-001 et relisez-le. Annulez puis relisez le stock initial.


-- Intermédiaire

-- Exercice 63 · Intermédiaire
-- Créer une procédure modifiant le prix d'une pièce.


-- Exercice 64 · Intermédiaire
-- Créer une procédure de réapprovisionnement.


-- Exercice 65 · Intermédiaire
-- Créer une procédure de retrait du stock qui refuse une quantité supérieure au stock disponible.


-- Exercice 66 · Intermédiaire
-- Créer une procédure d'ajout d'une pièce à une commande en attente.


-- Exercice 67 · Intermédiaire
-- Tester l'annulation d'une transaction lorsque l'ajout échoue.


-- Difficile

-- Exercice 68 · Difficile
-- Créer une procédure `ajouter_piece_commande` vérifiant le statut de la commande, la quantité demandée et la disponibilité du stock. Insérer la ligne au prix catalogue courant et décrémenter le stock. Si la pièce est déjà présente, augmenter la quantité en conservant le prix historique de la ligne.


-- Exercice 69 · Difficile
-- Créer une procédure `annuler_commande` qui accepte uniquement les commandes en attente, restitue au stock toutes les pièces réservées et passe la commande au statut `annulee`. Une deuxième tentative d'annulation ne doit jamais recréditer le stock.


-- Exercice 70 · Difficile
-- Simuler deux clients achetant simultanément la dernière unité d'une pièce, depuis deux sessions MySQL. Reproduire le problème, puis le résoudre avec `SELECT ... FOR UPDATE` ou une mise à jour atomique conditionnée par le stock disponible. Vérifier qu'une seule opération réussit.

