-- À exécuter une seule fois sur un volume créé avec les anciens noms.
-- Le renommage InnoDB est atomique sur les deux bases.
RENAME TABLE
    lego_store.clients TO lego_store.customers,
    lego_store.pieces TO lego_store.parts,
    lego_store.commandes TO lego_store.orders,
    lego_store.lignes_commande TO lego_store.order_items,
    atelier_csv.clients TO atelier_csv.customers,
    atelier_csv.pieces TO atelier_csv.parts,
    atelier_csv.commandes TO atelier_csv.orders,
    atelier_csv.lignes_commande TO atelier_csv.order_items;
