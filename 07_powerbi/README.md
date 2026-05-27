# Dashboard Power BI

## Prérequis
- Power BI Desktop (gratuit)
  Télécharger : https://powerbi.microsoft.com/fr-fr/desktop/
- SQL Server avec DWH_Ventes chargé

## Ouvrir le dashboard
1. Ouvrir Power BI Desktop
2. Fichier → Ouvrir → DWH_Ventes_Dashboard.pbix

## Reconnecter la source de données
Si tu ouvres sur une autre machine :
1. Accueil → Transformer les données → Paramètres de la source de données
2. Changer la source :
   Serveur : localhost (ou nom de ton instance SQL Server)
   Base    : DWH_Ventes
3. Fermer et appliquer

## Contenu du dashboard
- KPI CA Total avec croissance vs année précédente
- CA par catégorie de produit (Northwind vs Superstore)
- Évolution mensuelle du CA
- Carte géographique par pays
- Top 10 clients par CA
- Slicers : Année / Mois / Source / Catégorie