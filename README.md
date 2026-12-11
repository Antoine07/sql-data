# Cours SQL – LEGO Store

Deux jours, 14 heures, avec PostgreSQL 17 et Docker Compose. Ouvrez **docs/index.html** dans un navigateur. Les chapitres proposent un mode diaporama, une lecture continue et une version imprimable. L’atelier peut être utilisé hors ligne après construction des images Docker.

## Démarrer depuis le terminal

Placez-vous dans le dossier qui contient `compose.yaml`. Docker et le module Compose doivent être installés et le moteur Docker démarré.

```sh
docker compose up -d --wait
docker compose exec postgres psql -U atelier -d lego_store
```

Dans l’invite `lego_store=#`, essayez ces commandes. Les commandes de psql qui commencent par une barre oblique inverse se terminent par un retour à la ligne.

```sql
\dt
\d pieces
SELECT count(*) FROM pieces;
SELECT reference, nom, stock FROM pieces ORDER BY id LIMIT 5;
\q
```

Le catalogue contient 50 pièces. Avec un client psql déjà installé sur votre ordinateur, utilisez `psql -h 127.0.0.1 -p 5435 -U atelier -d lego_store`. Le mot de passe de cette sandbox est `atelier`. Si le port est occupé, faites `export LEGO_PG_PORT=5436` avant le démarrage et utilisez 5436 pour la connexion depuis l’hôte. Pour voir le diagnostic d’initialisation, tapez `docker compose logs postgres`.

## Charger les CSV avec JupyterLab

Depuis le dossier du projet, démarrez les deux services. La première exécution construit l’image JupyterLab.

```sh
docker compose up -d --build --wait
```

Ouvrez [le notebook d’import dans JupyterLab](http://127.0.0.1:8888/lab/tree/01_import_csv.ipynb). Entrez le jeton local `atelier`, puis choisissez **Run → Run All Cells**. Vos modifications du notebook sont enregistrées dans le dossier `notebooks`. Pour changer le port ou le jeton, définissez `LEGO_JUPYTER_PORT` ou `LEGO_JUPYTER_TOKEN` avant le démarrage. Avec un autre port, adaptez aussi l’adresse du navigateur.

| Export CSV | Lignes |
|---|---:|
| clients.csv | 300 |
| pieces.csv | 120 |
| commandes.csv | 1 500 |
| lignes_commande.csv | 6 000 |

Les quatre fichiers de `csv/` utilisent UTF-8 et le séparateur point-virgule. Le notebook envoie les valeurs brutes dans des tables temporaires avec `COPY FROM STDIN`, nettoie la casse, les espaces et les décimales en SQL, puis insère ou met à jour les identifiants dans `atelier_csv`. Le lot est validé en une transaction. Vous pouvez relancer toutes les cellules et vérifier que les effectifs restent identiques.

Jupyter utilise le service Docker `postgres:5432` et la base `lego_store`. Les exercices du cours interrogent `public`. Pour retrouver le résultat de l’ETL depuis le terminal du cours, exécutez la requête suivante après le notebook.

```sql
SELECT count(*) FROM atelier_csv.lignes_commande;
```

Résultat attendu sur les fichiers fournis : **6 000 lignes de commande, 1 157 commandes validées et 36 835,70 € HT de ventes** sur l’ensemble de la période.

## Travailler sur les exercices

Les dix fichiers de `sandbox-sql/03_revision.sql` à `sandbox-sql/12_challenge.sql` sont vos feuilles de travail. Éditez-les sur votre ordinateur. Le conteneur les lit dans `/atelier`. Pour exécuter votre feuille sur les CTE, saisissez cette commande dans psql.

```text
\i /atelier/08_cte.sql
```

Depuis le terminal, utilisez `docker compose exec postgres psql -X -v ON_ERROR_STOP=1 -U atelier -d lego_store -f /atelier/08_cte.sql` pour arrêter le script à la première erreur. Les mesures d’optimisation se font dans une même connexion, sur des tables temporaires.

Les deux scripts dans `sandbox-sql/data` créent quatre tables puis chargent 100 clients, 50 pièces, 250 commandes et 1 000 lignes. Docker les exécute à la première création du volume. Pour reprendre après une pause, tapez `docker compose stop` puis `docker compose start`. Pour retrouver un jeu neuf en conservant votre travail, créez une autre base avec `docker compose exec postgres createdb -U atelier lego_essai` puis exécutez `docker compose exec postgres psql -X -v ON_ERROR_STOP=1 -U atelier -d lego_essai -f /atelier/data/01_schema.sql -f /atelier/data/02_data.sql`.

## Animer les deux jours

Jour 1 (7 h) — Révisions 1 h, contraintes 1 h 30, fonctions 1 h, agrégations 1 h 30, jointures 2 h.

Jour 2 (7 h) — CTE 1 h 30, vues 1 h, procédures et transactions 1 h 30, index et optimisation 1 h 30, challenge 1 h 30.

Pour tenir en 14 heures, la sélection conseillée comprend les exercices 1, 3, 6, 10, 13, 15, 20, 23, 29, 31, 36, 39, 41, 43, 47, 49, 55, 59, 64, 66, 67, 71, 73, 74. Les approfondissements conseillés sont les exercices 44, 52, 68, 77. L’exercice 80 réunit les dix questions du challenge final. Le barème sur 20 figure dans le dernier chapitre.

Prix en euros HT. Les ventes retiennent les commandes payées ou expédiées au prix unitaire historique. Le stock est réservé dès l’ajout d’une ligne à une commande en attente. Sur le jeu initial, le chiffre d’affaires est de 3 193,39 € pour 191 commandes validées. L’exercice à deux terminaux est détaillé dans `docs/concurrence.html`.
