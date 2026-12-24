@echo off
chcp 65001 >nul
rem Lance le scanner guard-system-100s sur un dossier (par defaut : ce depot).
rem Usage : "guard-system-100s - demarrer.bat" [dossier a scanner]
rem Aucune dependance npm, aucun .env : seulement Node 20+ et git.
set "RACINE=%~dp0..\.."
set "SCANNER=%RACINE%\plugin\skills\guard-system-100s\audit.mjs"
if not exist "%SCANNER%" ( echo Scanner introuvable : %SCANNER% & pause & exit /b 1 )
where node >nul 2>&1 || ( echo Node.js n'est pas installe ^(version 20 ou plus^). & pause & exit /b 1 )
set "CIBLE=%~1"
if "%CIBLE%"=="" set "CIBLE=%RACINE%"
if not exist "%CIBLE%\" ( echo Dossier introuvable : %CIBLE% & pause & exit /b 1 )
node "%SCANNER%" "%CIBLE%" --sans-reseau
echo.
if errorlevel 1 ( echo Au moins un bloquant : lire chaque ligne avant de conclure, faux positif possible. ) else ( echo Aucun bloquant. )
pause
