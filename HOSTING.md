# Héberger le mod et publier le guide Steam

Fichier prêt à envoyer : `dist/Niko-Traduction-Francaise.zip` (voir le SHA-256 dans `dist/Niko-Traduction-Francaise.zip.sha256`).
Il contient le dossier `Niko-Traduction-Francaise/` avec le mod, les scripts, le README et le guide.

## Option 1 — GitHub Releases (recommandé)

Gratuit, lien stable, pas de compte vendeur, téléchargement direct.

1. Crée un dépôt public sur github.com, nom par exemple `niko-french`.
2. Décompresse ce dossier de travail dans le dépôt, ou envoie seulement :
   `mod/`, `Traduction-Francaise.sh`, `Traduction-Francaise.bat`, `Traduction-Francaise.ps1`, `README.txt`, `GUIDE-STEAM.md`.
3. Dans le dépôt : onglet **Releases** → **Create a new release**.
4. Tag : `v1.0`. Titre : `Traduction française 1.0`.
5. Joins `dist/Niko-Traduction-Francaise.zip` dans **Attach binaries**.
6. Publie. Le lien de téléchargement est l'URL du fichier `.zip` de la release.

Le fichier `dist/Niko-Traduction-Francaise.zip.sha256` donne l'empreinte SHA-256 du zip, à coller dans la release.

## Option 2 — itch.io

Gratuit. Compte simple. Page dédiée au mod.

1. Crée un projet, type **Downloadable**, tarif **No thanks, just take me to the downloads** ou prix libre.
2. Upload `dist/Niko-Traduction-Francaise.zip`.
3. Coche **This file will be directly downloadable** pour éviter la page intermédiaire.
4. Publie et copie le lien de la page.

## Option 3 — archive.org

Gratuit, sans limite de taille, lien très stable.

1. Crée un item **Software** sur archive.org (bouton **Upload**).
2. Envoie le zip. Le lien direct est `https://archive.org/download/<identifiant>/Niko-Traduction-Francaise.zip`.

## Publier le guide sur Steam

1. Page de Here Comes Niko! dans Steam → onglet **Guides** → **Créer un guide**.
2. Titre : `Traduction française (FR) — installation facile`.
3. Colle le contenu de `GUIDE-STEAM.md` dans l'éditeur.
4. Remplace `[LIEN DU MOD — à coller ici]` par le lien de téléchargement.
5. Ajoute une image d'en-tête (une capture du jeu en français, ou le drapeau français sur fond sombre).
6. Langue du guide : **Français**.
7. Publie.

Note : l'éditeur Steam accepte le BBCode. Les titres `##` et le `**gras**` du fichier restent lisibles en texte brut ; pour un rendu propre dans Steam, remplace les titres par `[h2]...[/h2]` et le gras par `[b]...[/b]`.

## Après une mise à jour du jeu

Le mod peut devenir partiel ou bloquer le chargement du catalogue. Reconstruis le mod, remplace le zip dans la release (même tag ou `v1.0.1`) et mets à jour le guide.
