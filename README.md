# dotfiles-noctalia-murasaki

```text
     _____          ___                       ___                                   ___           ___     
    /  /::\        /  /\          ___        /  /\      ___                        /  /\         /  /\    
   /  /:/\:\      /  /::\        /  /\      /  /:/_    /  /\                      /  /:/_       /  /:/_   
  /  /:/  \:\    /  /:/\:\      /  /:/     /  /:/ /\  /  /:/      ___     ___    /  /:/ /\     /  /:/ /\  
 /__/:/ \__\:|  /  /:/  \:\    /  /:/     /  /:/ /:/ /__/::\     /__/\   /  /\  /  /:/ /:/_   /  /:/ /::\ 
 \  \:\ /  /:/ /__/:/ \__\:\  /  /::\    /__/:/ /:/  \__\/\:\__  \  \:\ /  /:/ /__/:/ /:/ /\ /__/:/ /:/\:\
  \  \:\  /:/  \  \:\ /  /:/ /__/:/\:\   \  \:\/:/      \  \:\/\  \  \:\  /:/  \  \:\/:/ /:/ \  \:\/:/~/:/
   \  \:\/:/    \  \:\  /:/  \__\/  \:\   \  \::/        \__\::/   \  \:\/:/    \  \::/ /:/   \  \::/ /:/ 
    \  \::/      \  \:\/:/        \  \:\   \  \:\        /__/:/     \  \::/      \  \:\/:/     \__\/ /:/  
     \__\/        \  \::/          \__\/    \  \:\       \__\/       \__\/        \  \::/        /__/:/   
                   \__\/                     \__\/                                 \__\/         \__\/    
```

My Debian setup after I got tired of looking at defaults.

Niri, Noctalia v5, SDDM, Nautilus, Firefox, Spotify. Everything tuned around the Murasaki theme.

This repo is here so I don't have to rebuild the whole thing from memory later.

## What's in here

The main pieces:

- Niri v5 config
- Noctalia v5 Murasaki config
- SDDM `blue-core-noctalia` login theme
- Login wallpaper synced with Noctalia
- Custom `phpont` greeter art
- GTK 3 and GTK 4 theme tweaks
- Papirus-Murasaki icons
- Nautilus as the main file manager
- Pywalfox colors for Firefox
- Spicetify Comfy theme for Spotify
- xdg-desktop-portal config for Niri
- Restore, sync, helper, and rollback scripts

It is a rice backup, but not just for screenshots. I actually use this.

## Restore

Clone it:

```bash
git clone <repo-url> ~/Documents/Git/dotfiles-noctalia-murasaki
cd ~/Documents/Git/dotfiles-noctalia-murasaki
```

Run the restore script:

```bash
./scripts/restore.sh
```

Check Niri before trusting anything:

```bash
niri validate --config ~/.config/niri-v5/config.kdl
```

Sync the login theme if the wallpaper or colors changed:

```bash
noctalia-sddm-sync || true
```

Then reboot:

```bash
sudo reboot
```

## Layout

```text
home/
  .config/
    niri-v5/
    noctalia/
    gtk-3.0/
    gtk-4.0/
    spicetify/
  .local/
    share/icons/Papirus-Murasaki/
    state/noctalia/
  .cache/
    wal/

system/
  etc/
    sddm.conf.d/
    xdg-desktop-portal/
  usr/
    share/
      sddm/themes/blue-core-noctalia/
      wayland-sessions/
    local/
      bin/
      sbin/

scripts/
  restore.sh

docs/
  MANIFEST.md
  SECRET_SCAN.txt
```

## Rollback scripts

```bash
sddm-noctalia-rollback
sddm-login-identity-rollback
noctalia-v5-rollback
noctalia-v5-smooth-rollback
noctalia-nautilus-super-e-rollback
noctalia-spicetify-pywalfox-rollback
mozilla-firefox-pywalfox-rollback
```

Read before running. Especially on a different machine.

## After changing wallpaper or theme

Run:

```bash
noctalia-sddm-sync
```

Then log out or reboot to check the login screen.
