-- Évaluation SQL — Transport de colis dans la région de Genève
-- Nom : __________________________  Prénom : __________________________
-- Durée : 2 h 30  |  Barème : 20 points  |  Travail individuel
--
-- Consignes
-- Répondez à Q1 à Q15 dans ce fichier et conservez leurs numéros.
-- Connexion MySQL : 127.0.0.1:3310, base geneve_colis, utilisateur et
-- mot de passe atelier. Depuis sandbox-examen, démarrez avec
-- docker compose up -d --wait. Adminer (facultatif) : http://127.0.0.1:8081.
-- Notation des schémas : hubs (1) -> routes (0..N) [PK hub_id, FK routes.hub_id].
-- Pour les schémas, Excalidraw est proposé : https://excalidraw.com
-- Si dessiner est impossible, une description dans les commentaires SQL suffit.
-- Vous pouvez aussi joindre une photo lisible du dessin dans le dossier rendu.
-- Q11 à Q13 demandent uniquement la requête qui prépare les données du graphique.
-- Utilisez geneve.sql comme source des données et la base geneve_colis.
-- Nommez le fichier rendu examen.sql.
-- Envoyez examen.sql en MP Discord à Antoine Lucsko ou à aahlucsko@gmail.com.
-- Si vous dessinez à la main, joignez une photo lisible du schéma.

USE geneve_colis;

-- A. JOINTURES, AGRÉGATIONS ET CONTRAINTES — 4 points

-- Q1 · Tournées et colis par dépôt — 1 point
-- Avec une jointure externe, affichez le nom de chaque dépôt, le nombre de
-- tournées et le nombre de colis qui lui sont associés sur toute la période.
-- Conservez un dépôt même s’il n’a aucune tournée ni colis.


-- Q2 · Poids moyen par statut — 1 point
-- Pour chaque statut de colis, affichez le nombre de colis et le poids moyen
-- en kg, triés par nombre décroissant puis par statut.


-- Q3 · Contrainte CHECK — 1 point
-- Consultez la définition de parcels et identifiez le CHECK qui contrôle le
-- poids. En commentaire, donnez un INSERT de test qui serait refusé et expliquez
-- pourquoi. Ne lancez pas cet INSERT.


-- Q4 · Contrainte UNIQUE — 1 point
-- Affichez les index de parcels. Identifiez l’index qui garantit l’unicité du
-- tracking_code et expliquez ce qui arriverait à une tentative de doublon.


-- B. MODÉLISER LES EXPÉDITIONS — 5 points

-- Q5 · Les données métier — 1,5 point
-- Dessinez le schéma relationnel des quatre tables de geneve.sql, si possible.
-- À défaut, décrivez-le en texte ou joignez une photo dans le dossier rendu.
-- Indiquez les clés primaires et étrangères, les cardinalités minimales et
-- maximales aux deux extrémités de chaque lien. Citez deux contraintes du
-- script et donnez pour chacune un exemple de donnée refusée.
-- Votre réponse ou nom de fichier image :


-- Q6 · Concevoir le schéma en étoile — 1 point
-- Pour analyser le poids et le montant facturé par date de départ, dépôt et
-- commune, dessinez un schéma en étoile à partir des informations suivantes.
-- Le grain est une ligne
-- par colis. Dimensions : dim_date (PK departure_date, year_no, month_no),
-- dim_hub (PK hub_id, hub_name), dim_town (PK town_id, town_name, sector).
-- Faits : fact_shipments (PK parcel_id, FK departure_date, hub_id, town_id,
-- tracking_code, status, weight_kg, fee_chf, revenue_chf). Le revenu est
-- fee_chf si status = delivered et zéro sinon.
-- Votre réponse :


-- Q7 · Créer le schéma en étoile — 2,5 points
-- Dans une nouvelle base nommée geneve_analytics, créez les quatre tables du
-- schéma en étoile défini à Q6. Respectez les colonnes, clés primaires et
-- étrangères ainsi que les mesures définies en Q6. Choisissez des types SQL
-- adaptés aux données sources.
-- Grain : une ligne par colis. Chargez dimensions et faits depuis geneve_colis.
-- revenue_chf vaut fee_chf si status = delivered, zéro sinon. Vérifiez 31 faits.
-- Après chargement, exécutez USE geneve_colis pour les questions suivantes.


-- C. CONTRÔLER LES DÉPARTS — 4 points

-- Q8 · Une vue pour l’exploitation — 1,5 point
-- Créez cette vue dans geneve_colis (USE geneve_colis après la Q7).
-- Créez ou remplacez la vue v_shipments avec une ligne par colis, tous statuts
-- confondus. Exposez parcel_id, tracking_code, route_id, departure_date,
-- hub_name, town_name, status, weight_kg et fee_chf. Vérifiez en SQL que les
-- nombres de lignes et de colis distincts correspondent au nombre source.


-- Q9 · Les tournées en surcharge — 1,5 point
-- À partir de v_shipments, utilisez une CTE pour calculer le poids prévu de
-- chaque tournée du 11 décembre 2026 ayant des colis. Comptez tous les statuts.
-- Joignez routes et affichez uniquement les dépassements stricts avec route_id,
-- planned_kg, capacity_kg et excess_kg, le poids en trop.
-- Si la vue n'a pas été créée, calculez le même résultat à partir de parcels et routes.


-- Q10 · Les précautions de manutention — 1 point
-- Listez par ordre croissant les tracking_code des colis ready dont le tableau
-- tags de options_json contient la valeur exacte fragile. Utilisez une fonction
-- JSON.
-- Exemple de options_json : {"tags": ["fragile", "signature"]}
-- Révision : docs/documents-json.html#slide-3 (« Chercher et enrichir un tableau »).


-- D. PRÉPARER TROIS GRAPHIQUES — 5 points
-- Pour chaque graphique, fournissez la requête MySQL qui prépare les données.
-- La requête MySQL seule est évaluée selon le barème indiqué pour chaque question. Vous pouvez utiliser
-- les tables sources si la vue manque.

-- Q11 · Barres horizontales par commune — 1,5 point
-- Comptez les colis delivered par commune, sur toute la période, en conservant
-- les communes à zéro. Renvoyez town_name et delivered_count, par effectif
-- décroissant puis par nom croissant. Le graphique place les communes en
-- ordonnée et le nombre de colis en abscisse.


-- Q12 · Revenus reconnus par date de départ — 2 points
-- Utilisez prioritairement geneve_analytics.fact_shipments et
-- geneve_analytics.dim_date,
-- reliées par departure_date, pour totaliser revenue_chf par date de départ.
-- Gardez uniquement les dates ayant
-- au moins un colis delivered. Si Q7 n'a pas abouti, utilisez parcels et routes
-- dans geneve_colis et calculez le revenu avec CASE WHEN.
-- Renvoyez departure_date et revenue_chf par date croissante. L’axe horizontal
-- porte la date de départ, l’axe vertical le revenu reconnu en CHF.


-- Q13 · Barres empilées par dépôt — 1,5 point
-- Le 11 décembre 2026, calculez le poids à charger et déjà à bord par dépôt.
-- Renvoyez hub_name, status et total_kg pour ready et loaded. Le graphique
-- place les dépôts en abscisse, le poids en kg en ordonnée et distingue les
-- deux statuts par couleur. Il n'est pas nécessaire de produire les couples
-- dépôt/statut absents des données.


-- E. SIMULER UN CHARGEMENT — 2 points

-- Q14 · Le poids d’une tournée — 1 point
-- Utilisez DELIMITER // avant CREATE PROCEDURE et rétablissez DELIMITER ;
-- après END// pour que le client MySQL envoie le bloc complet.
-- Créez route_weight avec l’identifiant de tournée en entrée (IN) et le poids
-- prévu en kg en sortie (OUT), tous statuts confondus. Une tournée vide renvoie
-- zéro. Appelez la procédure pour les tournées 109 et 112 et affichez les deux
-- valeurs.


-- Q15 · Un essai réversible — 1 point
-- Dans une transaction explicite, affichez le statut de GE-030, passez ce seul
-- colis de ready à loaded et vérifiez le changement. Annulez avec ROLLBACK puis
-- relisez son statut. En commentaire, expliquez l’effet de cette annulation.
