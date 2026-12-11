-- Module 6 · CTE et décomposition des requêtes
-- Écrivez ici vos solutions. Lancez les blocs de modification dans une transaction.

-- Exercice 47
-- Calculer le montant de chaque commande dans une CTE.


-- Exercice 48
-- Identifier les commandes supérieures au panier moyen.


-- Exercice 49
-- Identifier les clients dépensant plus que la moyenne des clients acheteurs.


-- Exercice 50
-- Calculer la contribution de chaque couleur au chiffre d'affaires total.


-- Exercice 51
-- Utiliser deux CTE successives pour calculer le chiffre d'affaires mensuel et sa moyenne.


-- Exercice 52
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


-- Exercice 53
-- Analyse de Pareto des ventes
-- 
-- Déterminer les pièces qui représentent ensemble au moins 80 % du chiffre d'affaires.
-- 
-- Construire une première CTE pour calculer le chiffre d'affaires de chaque pièce, une deuxième pour calculer sa contribution relative et sa contribution cumulée, puis sélectionner les pièces jusqu'au franchissement du seuil de 80 %, en incluant la pièce qui fait franchir ce seuil.
-- 
-- Notions supplémentaires : `SUM() OVER`, `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW`, tri déterministe et `NULLIF`.


-- Exercice 54
-- Évolution mensuelle des ventes
-- 
-- Calculer le chiffre d'affaires de chaque mois, le chiffre d'affaires du mois précédent et le taux d'évolution mensuel. Identifier les mois dont le chiffre d'affaires dépasse la moyenne mensuelle mais dont les ventes sont en baisse par rapport au mois précédent.
-- 
-- Utiliser trois CTE : calendrier mensuel avec `generate_series`, chiffre d'affaires mensuel (y compris les mois sans vente), puis calcul des évolutions avec `LAG()`. Traiter les divisions par zéro et le premier mois sans historique.

