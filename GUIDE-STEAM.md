# Traduction française — Here Comes Niko!

[FR] Traduction complète du jeu en français : 722 textes (menus, dialogues, objectifs, panneaux). Installation en 2 minutes, sauvegarde automatique des fichiers d'origine, désinstallation propre.

**Téléchargement :** [LIEN DU MOD — à coller ici]

---

## Ce que contient le mod

Onze fichiers, placés dans `Here Comes Niko!_Data/StreamingAssets/aa` du jeu :

- `catalog.json`
- 10 fichiers `*.bundle` dans le sous-dossier `StandaloneWindows64`

L'installateur sauvegarde d'abord les fichiers d'origine dans `StreamingAssets/aa/_Backup_FR_Orig`, puis les remplace par ceux du mod. Une fois désinstallé, le jeu revient en anglais.

**À savoir :** le menu de langue du jeu reste sur « English ». C'est normal : la traduction remplace le texte anglais.

---

## Installation — Windows (recommandé)

1. Décompressez l'archive du mod dans un dossier, par exemple `Documents\Niko-FR`.
2. Fermez Here Comes Niko! s'il est ouvert.
3. Double-cliquez sur **`Traduction-Francaise.bat`**.
4. Le script détecte tout seul le dossier du jeu. Tapez **`1`** puis **Entrée** pour installer.
5. Lancez le jeu. Le menu affiche « C'est parti ! » et les dialogues sont en français.

« Traduction française installée dans : ... » = c'est bon.

### Installation manuelle (si le script échoue)

1. Dans Steam : clic droit sur **Here Comes Niko!** → **Gérer** → **Parcourir les fichiers locaux**.
2. Ouvrez `Here Comes Niko!_Data` puis `StreamingAssets` puis `aa`.
3. Copiez `catalog.json` du dossier `mod` dans `aa`, en écrasant l'ancien.
4. Copiez les 10 fichiers `.bundle` du dossier `mod\StandaloneWindows64` dans `aa\StandaloneWindows64`, en écrasant les anciens.
5. Lancez le jeu.

Pour revenir en arrière sans le script : Steam → clic droit sur le jeu → **Propriétés** → **Fichiers installés** → **Vérifier l'intégrité des fichiers du jeu**.

### Le jeu est sur un autre disque ?

Le script lit les bibliothèques Steam et trouve le jeu où qu'il soit. S'il ne le trouve pas, lancez :

```
Traduction-Francaise.bat install --path "D:\SteamLibrary\steamapps\common\Here Comes Niko\Here Comes Niko!_Data\StreamingAssets\aa"
```

---

## Installation — Linux / Steam Deck

1. Décompressez l'archive du mod.
2. Ouvrez un terminal dans ce dossier.
3. Fermez le jeu, puis lancez :

```
bash Traduction-Francaise.sh
```

4. Tapez **`1`** puis **Entrée** pour installer.
5. Lancez le jeu. Les textes sont en français.

### Sans menu

```
bash Traduction-Francaise.sh install
bash Traduction-Francaise.sh uninstall
bash Traduction-Francaise.sh status
```

Le script détecte Steam (`~/.steam`, `~/.local/share/Steam`, Flatpak, `/run/media`, `/media`, `/mnt`). Sinon :

```
bash Traduction-Francaise.sh install --path "/chemin/.../Here Comes Niko!_Data/StreamingAssets/aa"
```

---

## Désinstaller

Relancez le script et choisissez **`2`** (Désinstaller). Il restaure les fichiers d'origine depuis `aa/_Backup_FR_Orig`. Le jeu revient en anglais.

---

## Vérifier l'installation

Choisissez **`3`** (État) dans le menu. Le script affiche pour chaque fichier :

- `installe (identique au mod)` — tout va bien.
- `absent` — le fichier n'est pas là (jeu désinstallé ou mauvaise bibliothèque).
- `present mais different du mod` — une mise à jour Steam a changé le jeu. Le mod doit être reconstruit : signalez-le sur la page du mod.

---

## Problèmes fréquents

**Le jeu reste en anglais**
- Le jeu était-il fermé pendant l'installation ? Fermez-le et recommencez.
- Vérifiez que `catalog.json` et les 10 `.bundle` sont bien dans `Here Comes Niko!_Data/StreamingAssets/aa` (pas dans le dossier d'un autre jeu).
- Choisissez **`3`** (État) pour voir ce que le script voit.

**Le jeu affiche un écran vide ou une erreur au lancement**
- Une mise à jour Steam a changé le catalogue du jeu. Restaure les fichiers avec Steam (« Vérifier l'intégrité des fichiers ») puis signale le problème pour que le mod soit reconstruit.

**« Le jeu est lancé »**
- Fermez complètement le jeu (vérifiez avec le Gestionnaire des tâches / `pgrep -f "Here Comes Niko"` sous Linux) et relancez le script.

**« Jeu introuvable automatiquement »**
- Passez le dossier `aa` à la main avec `--path "chemin complet"`.

---

## Bon à savoir

- Les fichiers d'origine sont sauvegardés automatiquement avant remplacement : désinstallation propre.
- Le menu de langue du jeu reste sur « English » ; c'est cette version qui est traduite. La version japonaise du jeu n'est pas touchée.
- Les noms de lieux Hairball City, Turbine Town et Salmon Creek Forest restent en anglais. « Home » devient « Maison », « Public Pool » « Piscine publique », « The Bathhouse » « Les Bains », « Tadpole HQ » « QG des Têtards », « Gary's Garden » « Jardin de Gary ».
- Après une grosse mise à jour Steam, vérifiez l'état avec l'option 3.
- Le dossier `mod` peut être copié tel quel de Windows vers Linux et inversement (mêmes fichiers).

---

## Signaler un problème

Indiquez : Windows ou Linux, votre version du jeu (après mise à jour ?), l'écran où la traduction manque, et le texte exact affiché en anglais. Avec ça, la correction est rapide.
