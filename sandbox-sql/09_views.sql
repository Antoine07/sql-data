-- Module 7 · Vues SQL
-- Écrivez ici vos solutions. Lancez les blocs de modification dans une transaction.

-- Exercice 55
-- Créer une vue `v_stock_critique`.


-- Exercice 56
-- Créer une vue `v_montants_commandes`.


-- Exercice 57
-- Créer une vue `v_chiffre_affaires_clients`.


-- Exercice 58
-- Créer une vue `v_ventes_mensuelles`.


-- Exercice 59
-- Modifier une ligne de commande et observer son effet sur une vue classique puis sur une vue matérialisée.


-- Exercice 60
-- Créer une vue `v_bilan_clients` contenant le nombre de commandes validées, le chiffre d'affaires, le panier moyen et la date du dernier achat de chaque client, même sans commande. Réutiliser cette vue pour retrouver les clients au-dessus de la moyenne.


-- Exercice 61
-- Créer une vue `v_catalogue_public` exposant uniquement les informations commerciales des pièces disponibles. Créer un rôle de lecture et lui accorder l'accès à la vue sans lui donner accès directement aux tables.


-- Exercice 62
-- Créer une vue matérialisée des ventes mensuelles par couleur, ajouter un index unique sur le mois et la couleur, puis simuler une nouvelle vente. Comparer les résultats avant et après `REFRESH MATERIALIZED VIEW`, puis tester le rafraîchissement concurrent.

