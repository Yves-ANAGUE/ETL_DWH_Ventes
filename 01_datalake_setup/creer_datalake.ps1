# ═══════════════════════════════════════════════════════════
# SCRIPT : Création de la structure Data Lake locale
# Auteur : [YVES ANAGUE]
# Usage  : Exécuter dans PowerShell en tant qu'administrateur
#          .\creer_datalake.ps1
# ═══════════════════════════════════════════════════════════

param(
    [string]$BasePath = "C:\DataLake"
)

$today = Get-Date -Format "yyyy\MM\dd"

$sources = @(
    "EXCEL_Superstore",
    "SQL_Northwind"
)

$zones = @(
    "01_RAW",
    "02_BRONZE",
    "03_GOLD"
)

Write-Host "Creation du Data Lake dans : $BasePath" -ForegroundColor Cyan

foreach ($zone in $zones) {
    foreach ($source in $sources) {
        $path = "$BasePath\$zone\$source\$today"
        New-Item -ItemType Directory -Path $path -Force | Out-Null
        Write-Host "  OK : $path" -ForegroundColor Green
    }
}

Write-Host "`nData Lake cree avec succes !" -ForegroundColor Yellow
Write-Host "Structure :"
Get-ChildItem -Path $BasePath -Recurse -Directory |
    Select-Object FullName |
    Format-Table -HideTableHeaders