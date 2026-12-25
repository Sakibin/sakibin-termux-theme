#!/data/data/com.termux/files/usr/bin/bash
# Sakibin Termux Theme uninstaller — restores the latest install backup.
# https://github.com/Sakibin/sakibin-termux-theme
set -u

green=$'\033[38;5;114m'; blue=$'\033[38;5;75m'; muted=$'\033[38;5;245m'; reset=$'\033[0m'
ok()   { printf '%s✓%s %s\n' "$green" "$reset" "$1"; }
warn() { printf '%s!%s %s\n' "$blue" "$reset" "$1"; }

BACKUP_DIR=$(ls -d "$HOME"/.termux-theme-backup-* 2>/dev/null | sort | tail -n 1)

if [ -n "$BACKUP_DIR" ] && [ -d "$BACKUP_DIR" ]; then
  printf '%sBackup theke restore hocche: %s%s\n' "$muted" "$BACKUP_DIR" "$reset"
  for f in ".bashrc" ".termux/colors.properties" ".termux/font.ttf" ".sakibin-startup.sh"; do
    if [ -f "$BACKUP_DIR/$f" ]; then
      mkdir -p "$HOME/$(dirname "$f")"
      cp "$BACKUP_DIR/$f" "$HOME/$f"
      ok "Restore: ~/$f"
    else
      rm -f "$HOME/$f"
      ok "Remove (backup-e chilo na): ~/$f"
    fi
  done
else
  warn "Kono backup pawa jayni — theme files remove hocche."
  rm -f "$HOME/.sakibin-startup.sh" "$HOME/.termux/colors.properties" "$HOME/.termux/font.ttf"
  warn "~/.bashrc rekhe dilam (backup chara delete kora safe na)."
fi

rm -rf "$HOME/.termux-theme"

if command -v termux-reload-settings >/dev/null 2>&1; then
  termux-reload-settings 2>/dev/null || true
fi

printf '\n%s✓ Uninstall complete.%s Notun session kholo ba %ssource ~/.bashrc%s dao.\n' \
  "$green" "$reset" "$blue" "$reset"
