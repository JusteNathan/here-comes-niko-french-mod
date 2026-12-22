#!/usr/bin/env bash
# Installateur / desinstallateur de la traduction francaise de Here Comes Niko! (Linux).
# Usage : ./Traduction-Francaise.sh [install|uninstall|status] [--path DOSSIER_AA]
# Sans argument : menu interactif.
# DOSSIER_AA = .../Here Comes Niko!_Data/StreamingAssets/aa
set -u

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MOD_DIR="$SCRIPT_DIR/mod"
BUNDLE_FILES=(
  03643a7590b5e5d24f7286ab93571f42.bundle
  1ebd1bfc2cf2ee11e05e34646eeaae24.bundle
  47fd85a3711cc918b9391297118d79a1.bundle
  4905b544ea8643a95f63893877c89d79.bundle
  54e0eb42cb06f0808be450e22ffe472e.bundle
  57e9523e19cf1a89cdc9e22b2a40aeae.bundle
  7c0c7f4a4151a211dafd5ab26b1a26d4.bundle
  7e1a6ed7244a96f59ff930022c491c65.bundle
  a5095773b90b017868b45691d27b235d.bundle
  d8b95ac8328e2ebb27daa09891c37640.bundle
)
GAME_REL='steamapps/common/Here Comes Niko/Here Comes Niko!_Data/StreamingAssets/aa'
BACKUP_NAME='_Backup_FR_Orig'

say() { printf '%s\n' "$*"; }
err() { printf '%s\n' "$*" >&2; }

find_game() {
  local vdf lib vdfs=(
    "$HOME/.steam/steam/steamapps/libraryfolders.vdf"
    "$HOME/.local/share/Steam/steamapps/libraryfolders.vdf"
    "$HOME/.var/app/com.valvesoftware.Steam/.local/share/Steam/steamapps/libraryfolders.vdf"
  )
  for vdf in "${vdfs[@]}"; do
    [ -f "$vdf" ] || continue
    while IFS= read -r lib; do
      [ -n "$lib" ] && [ -d "$lib/$GAME_REL" ] && { printf '%s\n' "$lib/$GAME_REL"; return 0; }
    done < <(sed -n 's/^[[:space:]]*"path"[[:space:]]*"\(.*\)".*/\1/p' "$vdf")
  done
  local base dir
  for base in /run/media /media /mnt; do
    [ -d "$base" ] || continue
    while IFS= read -r dir; do
      [ -d "$dir/$GAME_REL" ] && { printf '%s\n' "$dir/$GAME_REL"; return 0; }
    done < <(find "$base" -maxdepth 3 -type d -name steamapps 2>/dev/null)
  done
  return 1
}

# Retourne 0 si le jeu tourne (Proton : processus Windows).
game_running() {
  pgrep -f 'Here Comes Niko!\.exe' >/dev/null 2>&1
}

check_payload() {
  local f
  for f in "${BUNDLE_FILES[@]}"; do
    if [ ! -f "$MOD_DIR/StandaloneWindows64/$f" ]; then
      err "Fichier du mod manquant : $MOD_DIR/StandaloneWindows64/$f"
      return 1
    fi
  done
  if [ ! -f "$MOD_DIR/catalog.json" ]; then
    err "Fichier du mod manquant : $MOD_DIR/catalog.json"
    return 1
  fi
  return 0
}

resolve_aa() {
  if [ -n "${1:-}" ]; then
    printf '%s\n' "$1"
    return 0
  fi
  local found
  found="$(find_game)" || return 1
  printf '%s\n' "$found"
}

same_file() {
  [ "$(sha256sum -- "$1" | cut -d' ' -f1)" = "$(sha256sum -- "$2" | cut -d' ' -f1)" ]
}

# $1 = fichier source (mod), $2 = chemin de destination dans le jeu, $3 = chemin de sauvegarde
install_one() {
  local src="$1" dst="$2" bak="$3"
  if [ -e "$dst" ] && [ ! -e "$bak" ]; then
    mkdir -p "$(dirname -- "$bak")" || return 1
    cp -p -- "$dst" "$bak" || { err "Sauvegarde impossible : $dst"; return 1; }
  fi
  mkdir -p "$(dirname -- "$dst")" || return 1
  cp -f -- "$src" "$dst" || { err "Copie impossible : $dst"; return 1; }
  if ! same_file "$src" "$dst"; then
    err "Verification echouee apres copie : $dst"
    return 1
  fi
  return 0
}

do_install() {
  local aa="$1" f
  check_payload || return 1
  if game_running; then
    err "Le jeu est lance. Ferme Here Comes Niko! puis relance l'installation."
    return 1
  fi
  if ! [ -d "$aa/StandaloneWindows64" ]; then
    err "Dossier introuvable : $aa/StandaloneWindows64"
    return 1
  fi
  for f in "${BUNDLE_FILES[@]}"; do
    install_one "$MOD_DIR/StandaloneWindows64/$f" "$aa/StandaloneWindows64/$f" "$aa/$BACKUP_NAME/StandaloneWindows64/$f" || return 1
  done
  install_one "$MOD_DIR/catalog.json" "$aa/catalog.json" "$aa/$BACKUP_NAME/catalog.json" || return 1
  say "Traduction francaise installee dans : $aa"
  say "Sauvegarde des fichiers d'origine : $aa/$BACKUP_NAME"
  say "Lance le jeu : le menu et les dialogues sont en francais."
  return 0
}

do_uninstall() {
  local aa="$1" f dst bak restored=0 failed=0
  if game_running; then
    err "Le jeu est lance. Ferme Here Comes Niko! puis relance la desinstallation."
    return 1
  fi
  if ! [ -d "$aa/StandaloneWindows64" ]; then
    err "Dossier introuvable : $aa/StandaloneWindows64"
    return 1
  fi
  if [ ! -d "$aa/$BACKUP_NAME" ]; then
    err "Sauvegarde introuvable : $aa/$BACKUP_NAME"
    err "Restaure les fichiers du jeu avec Steam (Proprietes > Fichiers installes > Verifier)."
    return 1
  fi
  for f in "${BUNDLE_FILES[@]}"; do
    dst="$aa/StandaloneWindows64/$f"; bak="$aa/$BACKUP_NAME/StandaloneWindows64/$f"
    if [ -e "$bak" ]; then
      cp -f -- "$bak" "$dst" && rm -f -- "$bak" && restored=$((restored + 1)) || { err "Restauration impossible : $f"; failed=1; }
    fi
  done
  if [ -e "$aa/$BACKUP_NAME/catalog.json" ]; then
    cp -f -- "$aa/$BACKUP_NAME/catalog.json" "$aa/catalog.json" && rm -f -- "$aa/$BACKUP_NAME/catalog.json" && restored=$((restored + 1)) || { err "Restauration impossible : catalog.json"; failed=1; }
  fi
  find "$aa/$BACKUP_NAME" -depth -type d -empty -delete 2>/dev/null
  if [ "$failed" -ne 0 ]; then
    return 1
  fi
  say "Traduction francaise desinstallee ($restored fichier(s) restaure(s))."
  say "Le jeu est revenu a l'anglais."
  return 0
}

do_status() {
  local aa="$1" f dst state
  if ! [ -d "$aa/StandaloneWindows64" ]; then
    err "Dossier introuvable : $aa/StandaloneWindows64"
    return 1
  fi
  say "Dossier : $aa"
  dst="$aa/catalog.json"
  if [ ! -e "$dst" ]; then state="absent"
  elif same_file "$MOD_DIR/catalog.json" "$dst"; then state="installe (identique au mod)"
  else state="present mais different du mod (jeu mis a jour ?)"; fi
  printf '  %-46s %s\n' 'catalog.json' "$state"
  for f in "${BUNDLE_FILES[@]}"; do
    dst="$aa/StandaloneWindows64/$f"
    if [ ! -e "$dst" ]; then state="absent"
    elif same_file "$MOD_DIR/StandaloneWindows64/$f" "$dst"; then state="installe (identique au mod)"
    else state="present mais different du mod (jeu mis a jour ?)"; fi
    printf '  %-46s %s\n' "$f" "$state"
  done
  if [ -d "$aa/$BACKUP_NAME" ]; then
    say "Sauvegarde des originaux presente : $aa/$BACKUP_NAME"
  else
    say "Aucune sauvegarde des originaux."
  fi
  return 0
}

usage() {
  say "Usage : $0 [install|uninstall|status] [--path DOSSIER_AA]"
  say "Sans argument : menu interactif."
  say "DOSSIER_AA = .../Here Comes Niko!_Data/StreamingAssets/aa (detecte automatiquement sinon)."
}

main() {
  local action="" custom_path="" aa
  while [ $# -gt 0 ]; do
    case "$1" in
      install|uninstall|status) action="$1" ;;
      --path)
        shift
        [ $# -gt 0 ] || { err "--path attend un dossier"; return 2; }
        custom_path="$1"
        ;;
      -h|--help) usage; return 0 ;;
      *) err "Option inconnue : $1"; usage; return 2 ;;
    esac
    shift
  done

  if ! aa="$(resolve_aa "$custom_path")"; then
    if [ -n "$action" ] || ! [ -t 0 ]; then
      err "Jeu introuvable automatiquement. Relance avec --path DOSSIER_AA."
      return 1
    fi
    err "Jeu introuvable automatiquement."
    read -r -p "Chemin du dossier aa : " custom_path || return 1
    aa="$(resolve_aa "$custom_path")" || { err "Dossier invalide."; return 1; }
  fi

  if [ -z "$action" ]; then
    if ! [ -t 0 ]; then usage; return 2; fi
    say "=== Here Comes Niko! - traduction francaise ==="
    say "Dossier : $aa"
    say "  1) Installer"
    say "  2) Desinstaller"
    say "  3) Etat"
    local choice
    read -r -p "Choix [1-3] : " choice || return 0
    case "$choice" in
      1) action=install ;;
      2) action=uninstall ;;
      3) action=status ;;
      *) err "Choix invalide."; return 2 ;;
    esac
  fi

  case "$action" in
    install) do_install "$aa" ;;
    uninstall) do_uninstall "$aa" ;;
    status) do_status "$aa" ;;
  esac
}

main "$@"
