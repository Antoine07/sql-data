# Sandbox d’examen — Genève

La sandbox de départ contient MySQL et Adminer. Pour la partie 2, vous devez la modifier vous-même afin d’y ajouter JupyterLab et les dépendances Python nécessaires.

## Démarrer

Depuis ce dossier, avec Docker Desktop lancé :

```sh
docker compose up -d --build --wait
docker compose ps
```

- MySQL : `127.0.0.1:3310`
- Adminer : <http://127.0.0.1:8081>

Dans Adminer, choisissez MySQL, serveur `mysql`, utilisateur `atelier`, mot de passe `atelier`, base `geneve_colis`. Pour la partie 2, créez un service JupyterLab dans `compose.yaml`, publiez-le sur un port distinct de celui du cours et montez le dossier `notebooks` dans le conteneur. Le notebook de départ est `notebooks/analyse_geneve.ipynb`. Configurez les variables de connexion MySQL dans le service Jupyter.

La sandbox du cours utilise un projet Compose indépendant : MySQL sur le port 3307, Adminer sur 8080 et JupyterLab sur 8888. Gardez les ports d’examen MySQL 3310 et Adminer 8081, et choisissez un autre port pour JupyterLab afin d’éviter les conflits.

Pour arrêter les services sans effacer les données :

```sh
docker compose stop
```

Pour réinitialiser la sandbox d’examen :

```sh
docker compose down -v
docker compose up -d --build --wait
```

## Droits MySQL

Au premier démarrage, `02_student_grants.sql` accorde au compte `atelier` le droit de créer les bases analytiques `geneve_analytics` et `geneve_snowflake`, puis les droits nécessaires pour y créer les tables. MySQL n’exécute les scripts d’initialisation qu’à la création du volume ; réinitialisez la sandbox si vous devez rejouer ces droits.
