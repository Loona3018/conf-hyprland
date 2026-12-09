# Pack Hyprland Monochrome

Contient toutes les configurations mises en place durant la session :

- **Hyprland** (`config/hypr/hyprland.lua`, `hyprpaper.conf`, `wallpaper.jpg`) :
  - Clavier AZERTY belge personnalisé (`be_caps` dans `config/xkb/symbols/be_caps`) : `Caps Lock` = `<`, `Maj + Caps Lock` = `>`, `AltGr + Caps Lock` = `\`
  - Raccourcis : `Super + Entrée` (terminal `kitty`), `Super + Q` (fermer fenêtre), `Super + Espace` (lanceur `wofi`), `Super + E` (`dolphin`), `Super + V` (flottant), `Super + M` (quitter Hyprland)
  - Pavé tactile : glissement à **4 doigts** horizontal pour changer de bureau
  - Thème monochrome : bordures gris clair/blanc (`rgba(e5e5e5ee)`), coins arrondis, ombre portée, flou
- **Waybar** (`config/waybar/`) : deux pilules flottantes noir & blanc en haut avec lanceur, espaces de travail, nom d’application active, luminosité, volume, batterie, heure, réseau et tray
- **Wofi, Dunst, Kitty, GTK, Qt/KDE & Portail XDG** (`config/wofi/`, `config/dunst/`, `config/kitty/`, `config/gtk-3.0/`, `config/gtk-4.0/`, `config/kdeglobals`, `config/qt6ct/`, `config/systemd/user/`) : thème sombre & monochrome unifié

## 1. Installer les paquets nécessaires sur la tour

### Sur Fedora classique (`dnf`)
```bash
sudo dnf install hyprland xdg-desktop-portal-hyprland xdg-desktop-portal-gtk \
  waybar wofi hyprpaper dunst kitty qt6ct breeze-gtk papirus-icon-theme \
  jetbrains-mono-fonts-all
```

### Sur Bazzite (`rpm-ostree` + redémarrage)
```bash
rpm-ostree install hyprland xdg-desktop-portal-hyprland waybar wofi hyprpaper dunst kitty qt6ct
```
*(Puis redémarre le PC. Tu peux aussi copier la police `JetBrainsMono Nerd Font` dans `~/.local/share/fonts/` si elle n’est pas préinstallée.)*

## 2. Appliquer la configuration
```bash
chmod +x install.sh
./install.sh
```

Voir [conversation.md](conversation.md) pour le détail complet des échanges.
