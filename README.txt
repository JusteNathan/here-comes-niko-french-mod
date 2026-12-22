Here Comes Niko! - traduction francaise
=======================================

Contenu :
  mod/catalog.json                             <- catalogue Addressables modifie
  mod/StandaloneWindows64/*.bundle             <- 10 paquets de dialogues modifies
  Traduction-Francaise.sh                      <- lanceur Linux (menu : installer, desinstaller, etat)
  Traduction-Francaise.bat                     <- lanceur Windows (menu : installer, desinstaller, etat)
  Traduction-Francaise.ps1                     <- script appele par le .bat

Tous les textes anglais du jeu (722 entrees : menus, dialogues, objectifs, panneaux) sont traduits
en francais. Le menu de langue du jeu reste sur "English" : c'est la version anglaise qui contient
le francais.

Le lanceur trouve le dossier du jeu tout seul, sauvegarde les fichiers d'origine dans
StreamingAssets/aa/_Backup_FR_Orig, copie les fichiers du mod, et sait aussi tout remettre comme avant.

LINUX
  Dans un terminal, depuis ce dossier :
    bash Traduction-Francaise.sh
  Menu : 1 Installer, 2 Desinstaller, 3 Etat. Le script s'arrete apres l'action.

  Sans menu (ligne de commande) :
    bash Traduction-Francaise.sh install
    bash Traduction-Francaise.sh uninstall
    bash Traduction-Francaise.sh status
  Si le jeu n'est pas detecte, ajoute le dossier aa :
    bash Traduction-Francaise.sh install --path "/chemin/.../Here Comes Niko!_Data/StreamingAssets/aa"

WINDOWS
  Double-clic sur Traduction-Francaise.bat -> menu (1 Installer, 2 Desinstaller, 3 Etat).
  En ligne de commande :
    Traduction-Francaise.bat install
    Traduction-Francaise.bat uninstall
    Traduction-Francaise.bat status
    Traduction-Francaise.bat install --path "D:\SteamLibrary\steamapps\common\Here Comes Niko\Here Comes Niko!_Data\StreamingAssets\aa"

Guide complet (a copier dans un guide Steam) : GUIDE-STEAM.md

REGLES
  - Fermer le jeu avant d'installer ou de desinstaller.
  - L'installation remplace 11 fichiers du jeu (catalog.json + 10 *.bundle). Les originaux sont
    sauvegardes automatiquement dans StreamingAssets/aa/_Backup_FR_Orig avant remplacement.
  - Desinstaller restaure ces originaux. Le jeu revient a l'anglais.
  - Apres une mise a jour Steam du jeu, relancer "Etat" : s'il indique "different du mod",
    la traduction peut etre partielle et le mod doit etre reconstruit.
  - Le dossier "mod" peut etre copie tel quel sur Windows (memes fichiers).
