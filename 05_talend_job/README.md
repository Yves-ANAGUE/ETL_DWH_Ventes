# Job Talend — ETL GOLD vers DWH

## Prérequis
- Talend Open Studio for Data Integration (gratuit)
  Télécharger : https://www.talend.com/products/talend-open-studio/
- Java JDK 11
  Télécharger : https://adoptium.net
- SQL Server avec la base DWH_Ventes créée (voir 06_sql_server/)
- Fichiers GOLD générés (voir 03_nettoyage_python/ et 04_nettoyage_vba/)

## Importer le Job
1. Ouvrir Talend Open Studio
2. File → Import Items
3. Sélectionner Job_ETL_GOLD_vers_DWH.zip
4. Finish

## Configurer les variables de contexte
Dans le Job importé, onglet "Contexts" en bas :
| Variable    | Valeur à modifier          |
|-------------|---------------------------|
| CheminGold  | C:/DataLake/03_GOLD/      |
| SQLServeur  | localhost                  |
| SQLBase     | DWH_Ventes                |
| SQLUser     | sa (ou ton user SQL)      |
| SQLPassword | TON_MOT_DE_PASSE          |

## Exécuter
Onglet "Run" → bouton vert

## Ce que fait le Job
1. Vide FactVentes, DimClient, DimProduit
2. Charge Northwind GOLD → FactVentes
3. Charge Superstore GOLD → FactVentes
4. Remplit DimClient depuis FactVentes
5. Remplit DimProduit depuis FactVentes
6. Met à jour region_id