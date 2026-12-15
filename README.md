# Cours MySQL – LEGO Store

Deux jours, 14 heures, onze chapitres. Ouvrez **docs/index.html** pour parcourir le cours. L’atelier réunit MySQL 8.4, Adminer et JupyterLab. Les exercices relationnels et documentaires utilisent la même base MySQL.

Les chapitres 3 à 11 proposent chacun deux challenges en fin de chapitre. Le [chapitre d’optimisation SQL et d’analyse de données](docs/optimisation-data.html) introduit les modèles en étoile et en flocon, puis relie plans d’exécution, probabilités et optimisation sous contrainte. Son [script MySQL](docs/atelier/optimisation-data.sql) utilise des tables temporaires dans la session de travail.

## Démarrer depuis le terminal

Sur Mac, double-cliquez sur **Ouvrir JupyterLab.command** pour lancer l’atelier et ouvrir les deux interfaces. Depuis un terminal, placez-vous dans le dossier contenant `compose.yaml`. Pour reconstruire et démarrer les services, exécutez :

```sh
docker compose up -d --build --wait --remove-orphans
docker compose ps
docker compose exec mysql mysql -u atelier -p lego_course
```

Le mot de passe de l’utilisateur `atelier` est `atelier`. Depuis le client MySQL, vérifiez l’installation.

```sql
SELECT VERSION(), DATABASE();
SHOW TABLES;
SHOW CREATE TABLE order_items;
SELECT COUNT(*) AS pieces FROM pieces;
```

Résultat attendu : 6 pièces. [Adminer](http://127.0.0.1:8080/?server=mysql&username=atelier&db=lego_course) sélectionne le serveur `mysql`, l’utilisateur `atelier` et la base `lego_course`. Depuis un client installé sur l’hôte, connectez-vous à `127.0.0.1:3307`. Les ports hôte peuvent être changés avec `LEGO_MYSQL_PORT`, `LEGO_ADMINER_PORT` ou `LEGO_JUPYTER_PORT`.

Pour arrêter tout l’atelier, utilisez `docker compose stop`. MySQL initialise un volume dédié lors du premier démarrage. Reconstruire l’image JupyterLab conserve les données. Le premier téléchargement des images nécessite une connexion.

## Charger les CSV avec JupyterLab

Ouvrez [le notebook d’import](http://127.0.0.1:8888/lab/tree/01_import_csv.ipynb) et choisissez **Run → Run All Cells**. L’accès est local et sans jeton. Le notebook type les valeurs des CSV, les charge en tables temporaires, puis insère ou met à jour les enregistrements par identifiant dans une transaction. Une erreur de contrainte annule le lot. Rejouez le notebook et vérifiez les résultats dans Adminer.

| Table dans atelier_csv | Lignes |
|---|---:|
| `customers` | 300 |
| `parts` | 120 |
| `orders` | 1 500 |
| `order_items` | 6 000 |

Sur les fichiers fournis, on obtient 1 157 commandes validées et 36 835,70 € HT. La base du cours, `lego_course`, possède son propre jeu de référence.

## Travailler sur les exercices

Les énoncés, indices et résultats de contrôle sont accessibles depuis le [parcours](docs/index.html). Le jeu initial de `lego_course` contient 4 clients, 6 pièces, 5 commandes et 5 lignes de commande. Les commandes payées ou expédiées représentent 52 € de ventes. Le [chapitre sur les transactions](docs/transactions.html#slide-13) propose un exercice à deux sessions.

Pour le chapitre 11, copiez le script dans le conteneur démarré puis ouvrez le client MySQL.

```sh
docker compose cp docs/atelier/optimisation-data.sql mysql:/tmp/optimisation-data.sql
docker compose exec mysql mysql -u atelier -p lego_course
```

Dans le client, saisissez `source /tmp/optimisation-data.sql` et gardez la session ouverte pendant le chapitre.

## Animer les deux jours

Le [plan de formation](Plan_MySQL_LEGO_2_jours.md) détaille les objectifs et la progression. Après les exercices d’entrée, choisissez les exercices intermédiaires et les challenges selon le temps disponible. Réservez les deux dernières heures à l’évaluation individuelle.
