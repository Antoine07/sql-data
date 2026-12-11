-- Module 8 · Procédures stockées et transactions
-- Écrivez ici vos solutions. Lancez les blocs de modification dans une transaction.

-- Exercice 63
-- Créer une procédure modifiant le prix d'une pièce.


-- Exercice 64
-- Créer une procédure de réapprovisionnement.


-- Exercice 65
-- Créer une procédure de retrait du stock qui refuse une quantité supérieure au stock disponible.


-- Exercice 66
-- Créer une procédure d'ajout d'une pièce à une commande en attente.


-- Exercice 67
-- Tester l'annulation d'une transaction lorsque l'ajout échoue.


-- Exercice 68
-- Créer une procédure `ajouter_piece_commande` vérifiant le statut de la commande, la quantité demandée et la disponibilité du stock. Insérer la ligne au prix catalogue courant et décrémenter le stock. Si la pièce est déjà présente, augmenter la quantité en conservant le prix historique de la ligne.


-- Exercice 69
-- Créer une procédure `annuler_commande` qui accepte uniquement les commandes en attente, restitue au stock toutes les pièces réservées et passe la commande au statut `annulee`. Une deuxième tentative d'annulation ne doit jamais recréditer le stock.


-- Exercice 70
-- Simuler deux clients achetant simultanément la dernière unité d'une pièce, depuis deux sessions PostgreSQL. Reproduire le problème, puis le résoudre avec `SELECT ... FOR UPDATE` ou une mise à jour atomique conditionnée par le stock disponible. Vérifier qu'une seule opération réussit.

