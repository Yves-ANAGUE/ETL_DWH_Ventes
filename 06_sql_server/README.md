# Data Warehouse — SQL Server

## Prérequis
- SQL Server Developer Edition (gratuit)
  Télécharger : https://www.microsoft.com/fr-fr/sql-server/sql-server-downloads
- SQL Server Management Studio (SSMS)
  Télécharger : https://aka.ms/ssmsfullsetup

## Installation
1. Installer SQL Server Developer Edition
2. Installer SSMS
3. Ouvrir SSMS → se connecter à localhost
4. Ouvrir 01_creer_dwh.sql
5. Exécuter (F5)

## Structure du DWH
Schéma en étoile :
- FactVentes     : table de faits (~10 030 lignes)
- DimDate        : dimension temps (2000-2030)
- DimClient      : dimension clients
- DimProduit     : dimension produits
- DimRegion      : dimension région

## Ordre d'exécution
1. 01_creer_dwh.sql  → crée la base et les tables
2. Lancer le Job Talend pour charger les données