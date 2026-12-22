@echo off
rem Lanceur Windows de la traduction francaise de Here Comes Niko!
rem Double-clic : menu interactif. Arguments : install | uninstall | status [--path DOSSIER_AA]
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Traduction-Francaise.ps1" %*
if errorlevel 1 pause
