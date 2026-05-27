# Source : Superstore Sales Dataset

## Origine
Dataset public Kaggle — ventes d'une entreprise de fournitures américaine.
Téléchargé depuis : https://www.kaggle.com/datasets/vivek468/superstore-dataset-final

## Contenu
- Colonnes : 21 (Order ID, Customer, Product, Sales, Profit, etc.)
- Nombre de lignes : 9994
- Période : 2014-2017

## Note encodage
Le fichier original a des problèmes :
- Colonne Profit corrompue (format "41.9136;;;;;0")
- Certains noms de produits contiennent des virgules
Ces problèmes sont traités dans 03_nettoyage_python/