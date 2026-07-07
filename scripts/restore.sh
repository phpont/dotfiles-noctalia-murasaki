#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Restore dotfiles-noctalia-murasaki"
echo "root=$ROOT"
echo

read -r -p "Restore user configs into HOME? [y/N] " USER_ANS
if [[ "$USER_ANS" =~ ^[Yy]$ ]]; then
  mkdir -p "$HOME/.config" "$HOME/.local" "$HOME/.cache"

  [ -d "$ROOT/home/.config" ] && cp -a "$ROOT/home/.config/." "$HOME/.config/"
  [ -d "$ROOT/home/.local" ] && cp -a "$ROOT/home/.local/." "$HOME/.local/"
  [ -d "$ROOT/home/.cache" ] && cp -a "$ROOT/home/.cache/." "$HOME/.cache/"

  echo "User configs restored."
fi

read -r -p "Restore system configs with sudo? [y/N] " SYS_ANS
if [[ "$SYS_ANS" =~ ^[Yy]$ ]]; then
  sudo mkdir -p /etc/sddm.conf.d /etc/xdg-desktop-portal /usr/local/bin /usr/local/sbin /usr/share/wayland-sessions /usr/share/sddm/themes

  [ -d "$ROOT/system/etc/sddm.conf.d" ] && sudo cp -a "$ROOT/system/etc/sddm.conf.d/." /etc/sddm.conf.d/
  [ -d "$ROOT/system/etc/xdg-desktop-portal" ] && sudo cp -a "$ROOT/system/etc/xdg-desktop-portal/." /etc/xdg-desktop-portal/
  [ -d "$ROOT/system/usr/local/bin" ] && sudo cp -a "$ROOT/system/usr/local/bin/." /usr/local/bin/
  [ -d "$ROOT/system/usr/local/sbin" ] && sudo cp -a "$ROOT/system/usr/local/sbin/." /usr/local/sbin/
  [ -d "$ROOT/system/usr/share/wayland-sessions" ] && sudo cp -a "$ROOT/system/usr/share/wayland-sessions/." /usr/share/wayland-sessions/
  [ -d "$ROOT/system/usr/share/sddm/themes" ] && sudo cp -a "$ROOT/system/usr/share/sddm/themes/." /usr/share/sddm/themes/

  sudo chmod 0755 /usr/local/bin/* /usr/local/sbin/* 2>/dev/null || true

  echo "System configs restored."
fi

echo
echo "Recommended:"
echo "  niri validate --config ~/.config/niri-v5/config.kdl"
echo "  noctalia-sddm-sync || true"
echo "  sudo reboot"
