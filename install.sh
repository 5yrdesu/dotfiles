#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing packages (Arch / CachyOS)..."
sudo pacman -S --needed \
    kitty \
    fish \
    ttf-jetbrains-mono-nerd \
    fastfetch \
    mpd \
    rmpc \
    mpd-mpris

echo "==> Copying configs to ~/.config/..."
mkdir -p "$HOME/.config"
cp -rv "$SCRIPT_DIR/.config/"* "$HOME/.config/"

echo "==> Creating MPD directories..."
mkdir -p "$HOME/.local/share/mpd/playlists" "$HOME/.local/state/mpd" "$HOME/Music"

echo "==> Enabling MPD socket and MPRIS bridge..."
systemctl --user enable --now mpd.socket
systemctl --user enable --now mpd-mpris.service

echo ""
echo "Done! Next step:"
echo "  Link your music folder into ~/Music, e.g.:"
echo "    ln -s /path/to/your/music ~/Music/"
echo "  Then launch Kitty and run: rmpc"
