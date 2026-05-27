# Projet ETL & Data Warehouse — Northwind Traders & SuperStore Retail

## Description
Pipeline de données complet : nettoyage → Data Lake → ETL → 
Data Warehouse → visualisation Business Intelligence.

## Architecture
Excel/CSV (Superstore)  ──┐
├──► Data Lake local ──► Talend ETL ──► SQL Server DWH ──► Power BI
MySQL (Northwind)       ──┘

## Stack technique
| Outil | Rôle |
|---|---|
| Python / Pandas / Jupyter | Nettoyage données MySQL |
| VBA Excel | Nettoyage données Excel |
| PowerShell | Création structure Data Lake |
| Talend Open Studio | ETL automatisé |
| SQL Server + SSMS | Data Warehouse (schéma étoile) |
| Power BI Desktop | Dashboard & visualisation |

## Structure du dépôt
├── 01_datalake_setup/     → Script PowerShell création Data Lake
├── 02_sources_originales/ → Fichiers sources bruts
├── 03_nettoyage_python/   → Notebooks Jupyter nettoyage Northwind
├── 04_nettoyage_vba/      → Macros Excel nettoyage Superstore
├── 05_talend_job/         → Job ETL Talend exporté (.zip)
├── 06_sql_server/         → Scripts SQL création DWH
├── 07_powerbi/            → Fichier dashboard (.pbix)
└── docs/                  → Documentation et captures d'écran

## Installation complète sur une nouvelle machine

### Étape 1 — Prérequis à installer
- [ ] Python 3.10+ : https://www.python.org/downloads/
- [ ] MySQL 8.0 : https://dev.mysql.com/downloads/
- [ ] MySQL Workbench : https://dev.mysql.com/downloads/workbench/
- [ ] Java JDK 11 : https://adoptium.net
- [ ] Talend Open Studio : https://www.talend.com/products/talend-open-studio/
- [ ] SQL Server Developer : https://www.microsoft.com/fr-fr/sql-server/sql-server-downloads
- [ ] SSMS : https://aka.ms/ssmsfullsetup
- [ ] Power BI Desktop : https://powerbi.microsoft.com/fr-fr/desktop/

### Étape 2 — Cloner le dépôt
```bash
git clone https://github.com/TON_USERNAME/ETL_DWH_Ventes.git
cd ETL_DWH_Ventes
```

### Étape 3 — Créer le Data Lake
```powershell
.\01_datalake_setup\creer_datalake.ps1
```

### Étape 4 — Importer Northwind dans MySQL
MySQL Workbench → Server → Data Import
→ 02_sources_originales/northwind/northwind.sql

### Étape 5 — Nettoyage des données
```bash
cd 03_nettoyage_python
pip install -r requirements.txt
jupyter notebook
# Exécuter 01_nettoyage_northwind.ipynb
# Exécuter 02_nettoyage_superstore.ipynb
```
Pour Superstore : suivre les instructions dans 04_nettoyage_vba/README.md

### Étape 6 — Créer le DWH SQL Server
SSMS → Ouvrir 06_sql_server/01_creer_dwh.sql → F5

### Étape 7 — Importer et lancer le Job Talend
Talend → File → Import Items → 05_talend_job/Job_ETL_GOLD_vers_DWH.zip
Configurer les variables de contexte (voir 05_talend_job/README.md)
Run

### Étape 8 — Ouvrir Power BI
Power BI Desktop → Ouvrir → 07_powerbi/DWH_Ventes_Dashboard.pbix
Reconnecter à localhost/DWH_Ventes si nécessaire

## Résultats
- +10 000 lignes de ventes consolidées depuis 2 sources hétérogènes
- Pipeline ETL 100% automatisé (un seul clic dans Talend)
- Dashboard interactif : CA, marge, Top 10 clients, évolution 2014-2017

## Auteur
[YVES ANAGUE] — [https://www.linkedin.com/in/yves-san-nong-anague-5434a738a/?lipi=urn%3Ali%3Apage%3Ad_flagship3_profile_view_base_contact_details%3B7%2BGciAcBQPCY%2F4412kIpxA%3D%3D] — [yvesanague06@gmail.com]