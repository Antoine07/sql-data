-- Module 7 · CTE et décomposition des requêtes
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice R6.1 · Facile · Mise en route 1/3
-- Comptez les commandes payées ou expédiées dans `orders`. Ce filtre servira ensuite dans une CTE.


-- Exercice R6.2 · Facile · Mise en route 2/3
-- Retrouvez les quatre lignes de la commande 1 dans `order_items`. Affichez le montant HT de chaque ligne à partir de la quantité et du prix historique.


-- Exercice 47 · Facile · Mise en route 3/3
-- Écrivez une CTE nommée `order_totals` qui groupe les lignes par commande et additionne leurs montants HT. Dans le SELECT final, lisez le total de la commande 1. Vous devez retrouver 19,60 € HT.


-- Intermédiaire

-- Exercice 48 · Intermédiaire
-- Identifier les commandes supérieures au panier moyen.


-- Exercice 49 · Intermédiaire
-- Identifier les clients dépensant plus que la moyenne des clients acheteurs.


-- Exercice 50 · Intermédiaire
-- Calculer la contribution de chaque couleur au chiffre d'affaires total.


-- Exercice 51 · Intermédiaire
-- Utiliser deux CTE successives pour calculer le chiffre d'affaires mensuel et sa moyenne.


-- Difficile

-- Exercice 52 · Difficile
-- Clients dépensant plus que la moyenne
--
-- Le responsable du LEGO Store souhaite identifier les clients dont le montant total des achats est supérieur à la moyenne de l'ensemble des clients.
--
-- Règles métier :
--
-- - Seules les commandes payées ou expédiées sont retenues.
-- - Les clients sans achat sont conservés avec un montant de zéro.
-- - Le montant d'une ligne est calculé à partir de la quantité et du prix unitaire historique.
-- - La moyenne doit être calculée sur tous les clients, y compris ceux sans achat.
-- - Le résultat affiche le nom du client, son montant total et la moyenne générale.


-- Exercice 53 · Difficile
-- Analyse de Pareto des ventes
--
-- Déterminer les pièces qui représentent ensemble au moins 80 % du chiffre d'affaires.
--
-- Construire une première CTE pour calculer le chiffre d'affaires de chaque pièce, une deuxième pour calculer sa contribution relative et sa contribution cumulée, puis sélectionner les pièces jusqu'au franchissement du seuil de 80 %, en incluant la pièce qui fait franchir ce seuil.
--
-- Notions supplémentaires : `SUM() OVER`, `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW`, tri déterministe et `NULLIF`.


-- Exercice 54 · Difficile
-- Évolution mensuelle des ventes
--
-- Calculer le chiffre d'affaires de chaque mois, le chiffre d'affaires du mois précédent et le taux d'évolution mensuel. Identifier les mois dont le chiffre d'affaires dépasse la moyenne mensuelle mais dont les ventes sont en baisse par rapport au mois précédent.
--
-- Utiliser trois CTE : calendrier mensuel avec WITH RECURSIVE, chiffre d'affaires mensuel (y compris les mois sans vente), puis calcul des évolutions avec `LAG()`. Traiter les divisions par zéro et le premier mois sans historique.

