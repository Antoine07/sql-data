-- Jeu fictif reproductible. Les stocks sont les disponibilités APRÈS réservation.
CREATE TEMPORARY TABLE nombres (g INT PRIMARY KEY);
INSERT INTO nombres
WITH RECURSIVE serie(g) AS (
    SELECT 1 UNION ALL SELECT g+1 FROM serie WHERE g<250
) SELECT g FROM serie;
START TRANSACTION;
INSERT INTO clients(nom,email,ville)
SELECT CASE WHEN g <= 4 THEN ELT(g,'Alice','Bruno','Clara','David')
            ELSE CONCAT('Client ',LPAD(g,3,'0')) END,
       CONCAT('client',g,'@example.test'),
       CASE WHEN g=100 THEN 'Pau' WHEN g % 17 <> 0 THEN ELT(1+g%4,'Lyon','Lille','Tours','Nantes') END
FROM nombres WHERE g <= 100 ORDER BY g;
INSERT INTO pieces(reference,nom,couleur,prix,stock)
SELECT CONCAT('BR-',LPAD(g,3,'0')),
       CONCAT(ELT(1+(g-1)%5,'Brique','Plaque','Tuile','Axe','Roue'),' ',g),
       ELT(1+(g-1)%6,'Rouge','Bleu','Jaune','Noir','Vert','Blanc'),
       CASE WHEN g<=10 THEN 0.10 + ((g-1)%5)*0.10 ELSE (3+(g*7)%29)*0.10 END,
       CASE WHEN g=1 THEN 1 WHEN g%9=0 THEN 0 WHEN g%4=0 THEN g%10
            WHEN g%5=0 THEN 200 ELSE (g*13)%195 END
FROM nombres WHERE g <= 50 ORDER BY g;
INSERT INTO commandes(client_id,date_commande,statut)
SELECT 1+(g-1)%90,
       DATE_ADD(DATE_ADD(DATE '2026-01-01', INTERVAL (ELT(1+(g-1) DIV 50,0,1,3,4,5)) MONTH),
                INTERVAL ((g-1)%27) DAY),
       CASE WHEN g%9=0 THEN 'annulee' WHEN g%7=0 THEN 'en_attente'
            WHEN g%3=0 THEN 'payee' ELSE 'expediee' END
FROM nombres WHERE g <= 250 ORDER BY g;
INSERT INTO lignes_commande(commande_id,piece_id,quantite,prix_unitaire)
SELECT c.id,p.id,1+(c.id+k)%5,
       CASE WHEN c.id%5=0 THEN round(p.prix*0.9,2) ELSE p.prix END
FROM commandes c CROSS JOIN (SELECT g-1 AS k FROM nombres WHERE g<=4) rangs
CROSS JOIN pieces p WHERE p.id=CASE WHEN k=3 AND c.statut='annulee' THEN 45
                           WHEN k=3 AND extract(month FROM c.date_commande)=1 THEN 43
                           WHEN k=3 AND extract(month FROM c.date_commande)=2 THEN 44
                           ELSE 1+(c.id*3+k*7)%40 END
ORDER BY c.id,k;
COMMIT;
DROP TEMPORARY TABLE nombres;
