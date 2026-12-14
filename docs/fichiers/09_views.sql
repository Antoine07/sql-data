-- Module 8 · Vues SQL
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Exercice 55
-- Créer une vue `v_stock_critique`.


-- Exercice 56
-- Créer une vue `v_montants_commandes`.


-- Exercice 57
-- Créer une vue `v_chiffre_affaires_clients`.


-- Exercice 58
-- Créer une vue `v_ventes_mensuelles`.


-- Exercice 59
-- Comparer une vue agrégée et une copie de son résultat dans une table temporaire. Modifier une ligne en transaction, mesurer l’écart, puis annuler.


-- Exercice 60
-- Créer une vue `v_bilan_clients` contenant le nombre de commandes validées, le chiffre d'affaires, le panier moyen et la date du dernier achat de chaque client, même sans commande. Réutiliser cette vue pour retrouver les clients au-dessus de la moyenne.


-- Exercice 61
-- Créer v_catalogue_public avec les colonnes commerciales et un filtre stock > 0. Déterminer si la vue est modifiable dans information_schema.views et utiliser WITH CHECK OPTION pour protéger son filtre.


-- Exercice 62
-- Créer une synthèse mensuelle par couleur avec une clé primaire (mois, couleur). Écrire un rafraîchissement transactionnel. Interrompre le rafraîchissement après DELETE avec ROLLBACK et vérifier que les lignes restent présentes.

