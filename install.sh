#!/data/data/com.termux/files/usr/bin/bash
# Sakibin Termux Theme installer
# https://github.com/Sakibin/sakibin-termux-theme
#
# Usage:
#   bash install.sh "YourName"
#   curl -fsSL https://raw.githubusercontent.com/Sakibin/sakibin-termux-theme/main/install.sh | bash -s -- "YourName"
#
# Env options:
#   SKIP_PACKAGES=1   do not install packages with pkg
#   SKIP_FONT=1       do not download/install the font
set -u

RAW_BASE="https://raw.githubusercontent.com/Sakibin/sakibin-termux-theme/main"
FONT_API="https://api.github.com/repos/Zhaopudark/JetBrainsMonoNerdFonts/releases/latest"

purple=$'\033[38;5;141m'; green=$'\033[38;5;114m'; blue=$'\033[38;5;75m'
muted=$'\033[38;5;245m'; bold=$'\033[1m'; reset=$'\033[0m'
info() { printf '%s%s %s\n' "$purple" "$reset" "$1"; }
ok()   { printf '%s✓%s %s\n' "$green" "$reset" "$1"; }
warn() { printf '%s!%s %s\n' "$blue" "$reset" "$1"; }

# ---- name ----
NAME="${1:-}"
if [ -z "$NAME" ]; then
  if [ -r /dev/tty ]; then
    printf '%s Your name (prompt-e dekhabe): %s' "$purple" "$reset" > /dev/tty
    IFS= read -r NAME < /dev/tty || NAME=""
  fi
fi
# keep letters, numbers, space, dash, underscore, dot; trim; max 16 chars
NAME=$(printf '%s' "$NAME" | tr -cd 'A-Za-z0-9 _.-' | sed 's/^ *//; s/ *$//' | cut -c1-16)
[ -z "$NAME" ] && NAME="Sakibin"
NAME_LOWER=$(printf '%s' "$NAME" | tr 'A-Z' 'a-z' | tr -d ' ')
NAME_UPPER=$(printf '%s' "$NAME" | tr 'a-z' 'A-Z')

printf '\n%s%s %s SYSTEM%s %s— Termux theme install hocche%s\n\n' \
  "$purple" "$bold" "$NAME_UPPER" "$reset" "$muted" "$reset"

# ---- locate theme files (local clone or curl pipe) ----
SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd)
fi
THEME_DIR=""
TMP_DIR=""
if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/theme/colors.properties" ]; then
  THEME_DIR="$SCRIPT_DIR/theme"
  info "Local theme files use hocche: $THEME_DIR"
else
  TMP_DIR=$(mktemp -d)
  THEME_DIR="$TMP_DIR/theme"
  mkdir -p "$THEME_DIR"
  info "GitHub theke theme files download hocche..."
  for f in colors.properties bashrc.template startup.sh.template banner.py; do
    if ! curl -fsSL "$RAW_BASE/theme/$f" -o "$THEME_DIR/$f"; then
      warn "Download fail: theme/$f — internet check kore abar try koro."
      exit 1
    fi
  done
  ok "Theme files download hoiche"
fi

# ---- backup existing files ----
BACKUP_DIR="$HOME/.termux-theme-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR" "$HOME/.termux" "$HOME/.termux-theme"
backed=0
for f in ".bashrc" ".termux/colors.properties" ".termux/font.ttf" ".sakibin-startup.sh"; do
  if [ -f "$HOME/$f" ]; then
    mkdir -p "$BACKUP_DIR/$(dirname "$f")"
    cp "$HOME/$f" "$BACKUP_DIR/$f"
    backed=1
  fi
done
if [ "$backed" = "1" ]; then
  ok "Purono files backup: $BACKUP_DIR"
else
  rmdir "$BACKUP_DIR" 2>/dev/null || true
  info "Backup korar moto purono theme files chilo na"
fi

# ---- packages ----
if [ "${SKIP_PACKAGES:-0}" != "1" ]; then
  if command -v pkg >/dev/null 2>&1; then
    info "Packages install hocche (eza, fastfetch, gh, git, python, curl)..."
    pkg install -y eza fastfetch gh git python curl >/dev/null 2>&1 \
      && ok "Packages install hoiche" \
      || warn "Kichu package install hoyni — 'pkg update && pkg upgrade' diye abar try koro."
  else
    warn "pkg pawa jayni (Termux na?) — package install skip."
  fi
fi

# ---- font (JetBrains Mono + Nerd Font icons) ----
if [ "${SKIP_FONT:-0}" != "1" ]; then
  info "JetBrains Mono Nerd Font download hocche (~2.3 MB)..."
  font_url=""
  if command -v python3 >/dev/null 2>&1; then
    font_url=$(curl -fsSL "$FONT_API" 2>/dev/null | python3 -c '
import json, sys
try:
    d = json.load(sys.stdin)
    for a in d.get("assets", []):
        if a["name"].lower().endswith(".ttf"):
            print(a["browser_download_url"])
            break
except Exception:
    pass
' 2>/dev/null)
  fi
  if [ -z "$font_url" ]; then
    font_url=$(curl -fsSL "$FONT_API" 2>/dev/null \
      | grep -o '"browser_download_url": *"[^"]*\.ttf"' | head -n 1 \
      | sed 's/.*"\(https[^"]*\)"/\1/')
  fi
  font_ok=0
  if [ -n "$font_url" ] && curl -fsSL "$font_url" -o "$HOME/.termux/font.ttf.tmp"; then
    size=$(wc -c < "$HOME/.termux/font.ttf.tmp" 2>/dev/null || echo 0)
    if [ "$size" -gt 100000 ] 2>/dev/null; then
      mv "$HOME/.termux/font.ttf.tmp" "$HOME/.termux/font.ttf"
      font_ok=1
      ok "Nerd Font install hoiche"
    fi
  fi
  rm -f "$HOME/.termux/font.ttf.tmp"
  if [ "$font_ok" != "1" ]; then
    warn "Font download hoyni — fallback font try hocche..."
    if command -v pkg >/dev/null 2>&1; then
      pkg install -y ttf-jetbrains-mono ttf-nerd-fonts-symbols >/dev/null 2>&1 || true
    fi
    prefix="${PREFIX:-/data/data/com.termux/files/usr}"
    if [ -f "$prefix/share/fonts/TTF/JetBrainsMono-Regular.ttf" ]; then
      cp "$prefix/share/fonts/TTF/JetBrainsMono-Regular.ttf" "$HOME/.termux/font.ttf"
      warn "Fallback font bosano hoiche (kichu icon nao dekhate pare)."
    else
      warn "Font bosano jayni — icon gula box dekhate pare."
    fi
  fi
fi

# ---- write theme files with the user's name ----
cp "$THEME_DIR/colors.properties" "$HOME/.termux/colors.properties"
sed -e "s/__NAME_UPPER__/$NAME_UPPER/g" -e "s/__NAME__/$NAME_LOWER/g" \
  "$THEME_DIR/bashrc.template" > "$HOME/.bashrc"
sed -e "s/__NAME_UPPER__/$NAME_UPPER/g" -e "s/__NAME__/$NAME_LOWER/g" \
  "$THEME_DIR/startup.sh.template" > "$HOME/.sakibin-startup.sh"
chmod +x "$HOME/.sakibin-startup.sh"
cp "$THEME_DIR/banner.py" "$HOME/.termux-theme/banner.py"
ok "Theme files bosano hoiche (name: $NAME_LOWER)"

[ -n "$TMP_DIR" ] && rm -rf "$TMP_DIR"

if command -v termux-reload-settings >/dev/null 2>&1; then
  termux-reload-settings 2>/dev/null || true
fi

printf '\n%s✓ Install complete!%s\n' "$green$bold" "$reset"
printf '%sNext:%s notun Termux session kholo, ba ei command dao:\n' "$muted" "$reset"
printf '  %ssource ~/.bashrc%s\n' "$blue" "$reset"
printf '%sName change korte chaile abar install chalao notun name diye.%s\n' "$muted" "$reset"
printf '%sUninstall: bash uninstall.sh (backup theke purono theme fire ashbe)%s\n\n' "$muted" "$reset"
