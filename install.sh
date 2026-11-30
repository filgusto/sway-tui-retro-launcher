#!/usr/bin/env bash
# Idempotent installer for sway-tui-launcher.
# Symlinks the script into ~/.local/bin and adds the snippet to the sway config.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN="$HOME/.local/bin/sway-launcher"
CFG="${XDG_CONFIG_HOME:-$HOME/.config}/sway/config"
MARK="# --- sway-tui-launcher ---"

command -v python3 >/dev/null || { echo "python3 is required" >&2; exit 1; }
if ! command -v chafa >/dev/null; then
  echo "chafa is required. Install it (apt install chafa / pacman -S chafa / dnf install chafa)." >&2
  exit 1
fi

mkdir -p "$(dirname "$BIN")"
if [ -e "$BIN" ] && [ ! -L "$BIN" ]; then
  mv "$BIN" "$BIN.bak-$(date +%s)"
fi
ln -sfn "$REPO/sway-launcher" "$BIN"
chmod +x "$REPO/sway-launcher"
echo "linked $BIN -> $REPO/sway-launcher"

if [ -f "$CFG" ] && ! grep -qF "$MARK" "$CFG"; then
  if grep -qE '^\s*bindsym\s+\$mod\+d\b' "$CFG"; then
    echo "WARNING: \$mod+d is already bound in $CFG; not touching it."
    echo "Add the snippet manually (edit the key): $REPO/sway-config.snippet"
    exit 0
  fi
  cp "$CFG" "$CFG.bak-$(date +%s)"
  printf '\n' >> "$CFG"
  cat "$REPO/sway-config.snippet" >> "$CFG"
  echo "snippet appended to $CFG"
  command -v swaymsg >/dev/null && swaymsg reload || true
elif [ ! -f "$CFG" ]; then
  echo "No sway config at $CFG; add $REPO/sway-config.snippet manually."
else
  echo "sway config already contains the snippet"
fi
echo "Done. Check: sway-launcher --version"
