# Cours MySQL – LEGO Store

Deux jours, 14 heures, douze chapitres. Ouvrez **docs/index.html** pour parcourir le cours. L’atelier réunit MySQL 8.4, Adminer et JupyterLab. Les exercices relationnels et documentaires utilisent la même base MySQL.

Les [exemples commentés et les 24 exercices](example.md) suivent les douze chapitres du cours.

## Démarrer depuis le terminal

Sur Mac, double-cliquez sur **Ouvrir JupyterLab.command** pour lancer l’atelier et ouvrir les deux interfaces. Depuis un terminal, placez-vous dans le dossier contenant `compose.yaml`. Pour reconstruire et démarrer les services, exécutez :

```sh
docker compose up -d --build --wait --remove-orphans
docker compose ps
docker compose exec mysql mysql -u atelier -p lego_store
```

Le mot de passe de l’utilisateur `atelier` est `atelier`. Depuis le client MySQL, vérifiez l’installation.

```sql
SELECT VERSION(), DATABASE();
SHOW TABLES;
SHOW CREATE TABLE order_items;
SELECT COUNT(*) AS pieces FROM parts;
```

Résultat attendu : 50 pièces. [Adminer](http://127.0.0.1:8080/?server=mysql&username=atelier&db=lego_store) sélectionne le serveur `mysql`, l’utilisateur `atelier` et la base `lego_store`. Depuis un client installé sur l’hôte, connectez-vous à `127.0.0.1:3307`. Les ports hôte peuvent être changés avec `LEGO_MYSQL_PORT`, `LEGO_ADMINER_PORT` ou `LEGO_JUPYTER_PORT`.

Si votre volume MySQL provient de la version avec des noms de tables français, exécutez une fois `source /atelier/migrations/english_table_names.sql` dans le client MySQL avant le cours. Cette opération renomme ensemble les huit tables de `lego_store` et `atelier_csv` en conservant leurs données. Si vous avez créé les vues ou procédures des exercices sur ce volume, recréez leurs définitions avec les nouveaux noms. Une installation neuve utilise directement les noms anglais.

Pour arrêter tout l’atelier, utilisez `docker compose stop`. MySQL initialise un volume dédié lors du premier démarrage. Reconstruire l’image JupyterLab conserve les données. Le premier téléchargement des images nécessite une connexion.

## Charger les CSV avec JupyterLab

Ouvrez [le notebook d’import](http://127.0.0.1:8888/lab/tree/01_import_csv.ipynb) et choisissez **Run → Run All Cells**. L’accès est local et sans jeton. Le notebook type les valeurs des CSV, les charge en tables temporaires, puis insère ou met à jour les enregistrements par identifiant dans une transaction. Une erreur de contrainte annule le lot. Rejouez le notebook et vérifiez les résultats dans Adminer.

| Table dans atelier_csv | Lignes |
|---|---:|
| `customers` | 300 |
| `parts` | 120 |
| `orders` | 1 500 |
| `order_items` | 6 000 |

Sur les fichiers fournis, on obtient 1 157 commandes validées et 36 835,70 € HT. La base du cours, `lego_store`, possède son propre jeu de référence.

## Travailler sur les exercices

Les feuilles de travail se trouvent dans `sandbox-sql/`. Les modifier sur l’hôte puis, dans le client MySQL, charger par exemple la feuille des CTE :

```text
source /atelier/08_cte.sql
```

Le jeu initial contient 100 clients, 50 pièces, 250 commandes et 1 000 lignes. Le CA des 191 commandes payées ou expédiées vaut 3 193,39 € HT. Les essais d’écriture métier utilisent START TRANSACTION et ROLLBACK. Réalisez les essais DDL sur des objets de démonstration : de nombreuses instructions de structure provoquent une validation implicite. Pour observer deux réservations concurrentes, suivez le [protocole à deux terminaux](docs/concurrence.html).

Le chapitre [Documents JSON avec MySQL](docs/module-12.html) utilise la base `lego_store`. Gardez la même session du client MySQL pour créer les tickets de démonstration, interroger leurs lignes et comparer les plans d’exécution.

## Animer les deux jours

Chaque chapitre du cours commence par trois exercices faciles sur le jeu initial. Consacrez-leur ensemble cinq à dix minutes pour réactiver les acquis. La démonstration prépare ensuite les exercices intermédiaires. Pour terminer, choisissez un exercice difficile qui demande de vérifier le résultat ou de justifier un choix.

Jour 1 (7 h) — modélisation 1 h, révisions et transactions 1 h, contraintes 1 h, fonctions 1 h, agrégations 1 h 30 et jointures 1 h 30. Faites justifier une clé candidate, une règle d’intégrité et le grain de chaque agrégat.

Jour 2 (7 h) — CTE 1 h 15, vues 1 h, procédures et concurrence 1 h 15, index 1 h 15, documents JSON avec MySQL 1 h et restitution 1 h 15. Les exercices 52, 54, 59, 68, 70, 77, 87 et 88 préparent le challenge 80. Les autres exercices permettent d’adapter le rythme du groupe.
