-- Jeu fictif reproductible. Les stocks sont les disponibilités APRÈS réservation.
BEGIN;
INSERT INTO clients(nom,email,ville)
SELECT CASE WHEN g <= 4 THEN (ARRAY['Alice','Bruno','Clara','David'])[g]
            ELSE 'Client ' || lpad(g::text,3,'0') END,
       'client' || g || '@example.test',
       CASE WHEN g=100 THEN 'Pau' WHEN g % 17 <> 0 THEN (ARRAY['Lyon','Lille','Tours','Nantes'])[1+g%4] END
FROM generate_series(1,100) g ORDER BY g;
INSERT INTO pieces(reference,nom,couleur,prix,stock)
SELECT 'BR-' || lpad(g::text,3,'0'),
       (ARRAY['Brique','Plaque','Tuile','Axe','Roue'])[1+(g-1)%5] || ' ' || g,
       (ARRAY['Rouge','Bleu','Jaune','Noir','Vert','Blanc'])[1+(g-1)%6],
       CASE WHEN g<=10 THEN 0.10 + ((g-1)%5)*0.10 ELSE (3+(g*7)%29)*0.10 END,
       CASE WHEN g=1 THEN 1 WHEN g%9=0 THEN 0 WHEN g%4=0 THEN g%10
            WHEN g%5=0 THEN 200 ELSE (g*13)%195 END
FROM generate_series(1,50) g ORDER BY g;
INSERT INTO commandes(client_id,date_commande,statut)
SELECT 1+(g-1)%90,
       (DATE '2026-01-01' + make_interval(months => (ARRAY[0,1,3,4,5])[1+(g-1)/50])
        + ((g-1)%27)*interval '1 day')::date,
       CASE WHEN g%9=0 THEN 'annulee' WHEN g%7=0 THEN 'en_attente'
            WHEN g%3=0 THEN 'payee' ELSE 'expediee' END
FROM generate_series(1,250) g ORDER BY g;
INSERT INTO lignes_commande(commande_id,piece_id,quantite,prix_unitaire)
SELECT c.id,p.id,1+(c.id+k)%5,
       CASE WHEN c.id%5=0 THEN round(p.prix*0.9,2) ELSE p.prix END
FROM commandes c CROSS JOIN generate_series(0,3) k
CROSS JOIN pieces p WHERE p.id=CASE WHEN k=3 AND c.statut='annulee' THEN 45
                           WHEN k=3 AND extract(month FROM c.date_commande)=1 THEN 43
                           WHEN k=3 AND extract(month FROM c.date_commande)=2 THEN 44
                           ELSE 1+(c.id*3+k*7)%40 END
ORDER BY c.id,k;
COMMIT;
