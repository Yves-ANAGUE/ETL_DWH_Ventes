# Nettoyage des données — Python / Jupyter

## Prérequis
- Python 3.10+
- MySQL installé avec la base Northwind importée
- Jupyter Notebook ou VS Code avec extension Jupyter

## Installation des dépendances
```bash
pip install -r requirements.txt
```

## Ordre d'exécution
1. `01_nettoyage_northwind.ipynb` — extrait et nettoie les données MySQL
2. `02_nettoyage_superstore.ipynb` — nettoie le CSV Superstore

## Configuration
Dans `01_nettoyage_northwind.ipynb`, cellule 1, modifier :
```python
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="TON_MOT_DE_PASSE",  # ← changer ici
    database="northwind"
)
```

## Résultats
Les fichiers nettoyés sont sauvegardés dans :
- `C:/DataLake/03_GOLD/SQL_Northwind/YYYY/MM/DD/`
- `C:/DataLake/03_GOLD/EXCEL_Superstore/YYYY/MM/DD/`