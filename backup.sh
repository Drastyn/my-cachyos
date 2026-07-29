#!/usr/bin/env bash

set -euo pipefail

SOURCE="$HOME/.config"
DEST="$HOME/dotfiles"

echo "==> Creando estructura..."
mkdir -p "$DEST"

# Carpetas a respaldar
DIRS=(
    niri
    quickshell
    inir
    kitty
    fish
    fuzzel
    nvim
    uwsm
    systemd
    environment.d
    fontconfig
    gtk-3.0
    gtk-4.0
    qt6ct
    matugen
    mpv
    alacritty
    foot
    ghostty
    starship
    xsettingsd
)

# Archivos a respaldar
FILES=(
    starship.toml
    mimeapps.list
    user-dirs.dirs
    user-dirs.locale
    gtkrc
    gtkrc-2.0
    Trolltech.conf
)

echo "==> Copiando directorios..."

for dir in "${DIRS[@]}"; do
    if [[ -d "$SOURCE/$dir" ]]; then
        echo "  ✓ $dir"
        rm -rf "$DEST/$dir"
        mkdir -p "$DEST/$dir/.config"
        cp -a "$SOURCE/$dir" "$DEST/$dir/.config/"
    else
        echo "  - $dir (no existe)"
    fi
done

echo
echo "==> Copiando archivos..."

for file in "${FILES[@]}"; do
    if [[ -f "$SOURCE/$file" ]]; then
        echo "  ✓ $file"
        mkdir -p "$DEST/common/.config"
        cp -a "$SOURCE/$file" "$DEST/common/.config/"
    else
        echo "  - $file (no existe)"
    fi
done

echo
echo "=========================================="
echo " Backup finalizado."
echo " Dotfiles guardados en:"
echo " $DEST"
echo "=========================================="