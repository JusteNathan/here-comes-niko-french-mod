# Descriptifs du mod

## Une ligne (titre / accroche)

Traduction française complète de Here Comes Niko! — 722 textes, installation en 2 minutes, sauvegarde automatique des fichiers d'origine, désinstallation propre.

## Court (Steam, page itch.io, README)

Traduction française de Here Comes Niko! : menus, dialogues, objectifs et panneaux passent en français. L'installateur sauvegarde les fichiers d'origine avant de les remplacer ; une commande suffit pour installer, retirer ou vérifier l'état. Compatible Windows, Linux et Steam Deck. Le jeu revient à l'anglais dès que le mod est retiré.

## Long (page itch.io, dépôt GitHub)

Ce mod traduit Here Comes Niko! en français : 722 entrées de texte, soit tous les menus, les dialogues de personnages, les quêtes, les panneaux et les répliques de fin d'entretien.

**Simple.** Décompressez l'archive, lancez `Traduction-Francaise.bat` sous Windows ou `Traduction-Francaise.sh` sous Linux, choisissez « Installer ». Le script trouve le dossier du jeu tout seul, y compris sur un autre disque ou une autre bibliothèque Steam. Une installation manuelle en quelques étapes est aussi expliquée dans le guide.

**Propre.** L'installateur sauvegarde les fichiers d'origine (le catalogue Addressables et 10 paquets de dialogues) dans `StreamingAssets/aa/_Backup_FR_Orig` avant de les remplacer. L'option « Désinstaller » restaure ces originaux et le jeu redevient anglais.

**Sûr.** Avant d'installer, le script vérifie que le jeu est fermé et compare chaque fichier copié à l'original par empreinte SHA-256. L'option « État » indique si la traduction est bien installée et prévient si une mise à jour Steam a modifié le jeu.

**Sans dépendance.** Pas de logiciel tiers, pas de compte, rien à installer en dehors du jeu.

**Compatibilité.** Windows, Linux et Steam Deck. Les fichiers du mod sont identiques sur toutes les plateformes.

**En cas de mise à jour du jeu.** Si une mise à jour Steam change les textes ou le catalogue, la traduction peut cesser de fonctionner. L'option « État » le signale ; restaure alors le jeu avec Steam (« Vérifier l'intégrité des fichiers ») puis signale le problème pour que le mod soit reconstruit.
