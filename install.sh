#!/usr/bin/env bash
# Installer for Cilia-Melange — Fluxbox + GTK2 theme
# Tested on MX Linux with Fluxbox

set -euo pipefail

THEME_NAME="Cilia-Melange"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
USERNAME="$(whoami)"

FLUXBOX_DIR="$HOME/.fluxbox"
STYLES_DIR="$FLUXBOX_DIR/styles"
GTK2_THEMES_DIR="$HOME/.themes"

# ── helpers ──────────────────────────────────────────────────────────────────

backup() {
    local file="$1"
    if [ -f "$file" ]; then
        echo "  backing up: $file → $file.bak"
        cp "$file" "$file.bak"
    fi
}

# ── Fluxbox style ─────────────────────────────────────────────────────────────

echo "==> Installing Fluxbox style: $THEME_NAME"
mkdir -p "$STYLES_DIR/$THEME_NAME/pixmaps"
cp "$SCRIPT_DIR/Fluxbox style/Cilia/theme.cfg" \
   "$STYLES_DIR/$THEME_NAME/theme.cfg"
cp "$SCRIPT_DIR/Fluxbox style/Cilia/pixmaps/"*.xpm \
   "$STYLES_DIR/$THEME_NAME/pixmaps/"
echo "    → $STYLES_DIR/$THEME_NAME/"

# ── GTK2 theme ────────────────────────────────────────────────────────────────

echo "==> Installing GTK2 theme: $THEME_NAME"
mkdir -p "$GTK2_THEMES_DIR/$THEME_NAME/gtk-2.0"
cp "$SCRIPT_DIR/GTK2/Cilia_original/gtk-2.0/"* \
   "$GTK2_THEMES_DIR/$THEME_NAME/gtk-2.0/"
echo "    → $GTK2_THEMES_DIR/$THEME_NAME/gtk-2.0/"

# ── Fluxbox config files ──────────────────────────────────────────────────────

echo "==> Installing Fluxbox config files"
mkdir -p "$FLUXBOX_DIR"

for cfg in init keys menu; do
    src="$SCRIPT_DIR/Fluxbox configs/$cfg"
    dst="$FLUXBOX_DIR/$cfg"
    if [ -f "$src" ]; then
        backup "$dst"
        cp "$src" "$dst"
        echo "    → $dst"
    fi
done

# Update hardcoded username paths in init
sed -i "s|/home/[^/]*/\.fluxbox|/home/$USERNAME/.fluxbox|g" \
    "$FLUXBOX_DIR/init"

# Point styleFile at the newly installed theme
sed -i "s|^session\.styleFile:.*|session.styleFile: $STYLES_DIR/$THEME_NAME|" \
    "$FLUXBOX_DIR/init"

echo "    username substituted: alexsson → $USERNAME"

# ── Compton (optional compositor) ────────────────────────────────────────────

if [ -f "$SCRIPT_DIR/compton/compton.conf" ]; then
    echo "==> Installing compton config"
    COMPTON_DST="$HOME/.config/compton.conf"
    backup "$COMPTON_DST"
    cp "$SCRIPT_DIR/compton/compton.conf" "$COMPTON_DST"
    echo "    → $COMPTON_DST"
fi

# ── Bash extras (optional) ───────────────────────────────────────────────────

if [ "${1:-}" = "--with-bash" ]; then
    echo "==> Installing Bash extras"
    backup "$HOME/.Xdefaults"
    backup "$HOME/.bashrc"
    backup "$HOME/.dircolors"
    cp "$SCRIPT_DIR/Bash/Xdefaults"  "$HOME/.Xdefaults"
    cp "$SCRIPT_DIR/Bash/bashrc"     "$HOME/.bashrc"
    cp "$SCRIPT_DIR/Bash/dircolors"  "$HOME/.dircolors"
    echo "    → ~/.Xdefaults, ~/.bashrc, ~/.dircolors"
fi

# ── Done ──────────────────────────────────────────────────────────────────────

echo ""
echo "Installation complete."
echo ""
echo "Next steps:"
echo "  1. Apply the GTK2 theme:"
echo "       lxappearance   → Widget theme → $THEME_NAME"
echo "     or add to ~/.gtkrc-2.0:"
echo "       gtk-theme-name=\"$THEME_NAME\""
echo ""
echo "  2. Restart Fluxbox:"
echo "       fluxbox &   (after logout) or right-click desktop → Restart"
echo ""
echo "  3. If using compton/picom for compositing, restart it:"
echo "       pkill compton; compton --config ~/.config/compton.conf &"
echo ""
echo "  Pass --with-bash to also install Bash/terminal configs."
