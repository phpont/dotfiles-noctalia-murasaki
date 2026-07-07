# dotfiles-noctalia-murasaki

Snapshot of my Debian + Niri + Noctalia v5 Murasaki setup.

## Includes

- Niri v5 config.
- Noctalia v5 Murasaki visual state.
- SDDM blue-core-noctalia login theme.
- GTK 3/GTK 4 Murasaki overrides.
- Papirus-Murasaki icons.
- Pywal/Pywalfox Murasaki cache.
- Spicetify Comfy + NoctaliaMurasaki.
- Niri xdg-desktop-portal override.
- Local helper and rollback scripts.

## Does not include

- Firefox profiles.
- Browser cookies/passwords.
- SSH keys.
- Git credentials.
- Full caches.
- Private tokens.

## Restore

Run:

    ./scripts/restore.sh

Then validate:

    niri validate --config ~/.config/niri-v5/config.kdl
    noctalia-sddm-sync || true

