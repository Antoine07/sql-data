-- Module 8 · Vues SQL
-- Écrivez ici vos solutions. Testez les écritures DML dans une transaction InnoDB.

-- Facile

-- Exercice R7.1 · Facile · Mise en route 1/3
-- Dans `parts`, listez la référence et le stock des pièces dont le stock est compris entre 1 et 9. Triez par stock puis par référence.


-- Exercice R7.2 · Facile · Mise en route 2/3
-- Comptez les références trouvées avec ce même filtre. Vérifiez que les pièces en rupture sont exclues.


-- Exercice 55 · Facile · Mise en route 3/3
-- Reprenez la sélection des références, des noms et des stocks de 1 à 9 unités. Enregistrez-la dans la vue `v_low_stock` avec CREATE OR REPLACE VIEW, puis comptez ses lignes. Le jeu initial doit en donner 10.


-- Intermédiaire

-- Exercice 56 · Intermédiaire
-- Créer une vue `v_order_totals`.


-- Exercice 57 · Intermédiaire
-- Créer une vue `v_customer_revenue`.


-- Exercice 58 · Intermédiaire
-- Créer une vue `v_monthly_sales`.


-- Exercice 59 · Intermédiaire
-- Comparer une vue agrégée et une copie de son résultat dans une table temporaire. Modifier une ligne en transaction, mesurer l’écart, puis annuler.


-- Difficile

-- Exercice 60 · Difficile
-- Créer une vue `v_customer_summary` contenant le nombre de commandes validées, le chiffre d'affaires, le panier moyen et la date du dernier achat de chaque client, même sans commande. Réutiliser cette vue pour retrouver les clients au-dessus de la moyenne.


-- Exercice 61 · Difficile
-- Créer v_public_catalog avec les colonnes commerciales et un filtre stock > 0. Déterminer si la vue est modifiable dans information_schema.views et utiliser WITH CHECK OPTION pour protéger son filtre.


-- Exercice 62 · Difficile
-- Créer une synthèse mensuelle par couleur avec une clé primaire (mois, couleur). Écrire un rafraîchissement transactionnel. Interrompre le rafraîchissement après DELETE avec ROLLBACK et vérifier que les lignes restent présentes.

