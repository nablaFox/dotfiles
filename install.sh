#!/bin/bash

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$HOME/.dotfiles"
REPO="nablaFox/dotfiles" # Change this to your fork's owner/repo.

function bprint() {
  echo -e "\e[1;34m$1\e[0m"
}

function gprint() {
  echo -e "\e[1;32m$1\e[0m"
}

function main() {
  bprint "Updating system"
  sudo pacman --noconfirm --needed -Syu

  if ! command -v git &>/dev/null; then
    bprint "Installing git"
    sudo pacman --noconfirm --needed -S git
  fi

  bprint "Cloning dotfiles"
  git clone --branch main "https://github.com/$REPO.git" "$SCRIPT_DIR"

  aurhelper=""

  until [ "$aurhelper" = "yay" ] || [ "$aurhelper" = "paru" ]; do
    printf 'AUR helper to use? (yay or paru): '

    if ! IFS= read -r aurhelper; then
      printf '\nNo input detected. Exiting.\n' >&2
      exit 1
    fi

    case "$aurhelper" in
    yay | paru)
      bprint "Installing $aurhelper"
      git clone https://aur.archlinux.org/"$aurhelper".git "$HOME/$aurhelper"
      (cd "$HOME/$aurhelper" && makepkg --noconfirm -si --syncdeps)
      rm -rf "$HOME/$aurhelper"
      ;;
    *)
      printf '  → Invalid choice: %q\n' "$aurhelper"
      ;;
    esac
  done

  bprint "Installing packages"

  while read -r pkg; do
    [[ -z "$pkg" ]] && continue

    if [[ "$pkg" =~ ^# ]]; then
      gprint "── Installing ${pkg#\# } ──"
      continue
    fi

    $aurhelper --noconfirm --needed -S "$pkg"

  done <"$SCRIPT_DIR/packages.txt"

  bprint "Installing gtk-theme"
  git clone https://github.com/vinceliuice/Graphite-gtk-theme "$HOME/gtk-theme"
  "$HOME"/gtk-theme/install.sh --libadwaita -c dark --tweaks rimless
  rm -rf "$HOME/gtk-theme"

  bprint "Installing qt-theme"
  (
    qt_theme_tmp=$(mktemp -d)
    trap 'rm -rf -- "$qt_theme_tmp"' EXIT
    qt_theme_url="https://raw.githubusercontent.com/vinceliuice/Graphite-kde-theme/main/Kvantum/Graphite/GraphiteDark"
    qt_theme_dir="$HOME/.themes/GraphiteDark/Kvantum"

    curl -fsSL --fail-early --remote-name-all --output-dir "$qt_theme_tmp" \
      "$qt_theme_url".{kvconfig,svg}
    install -Dm644 -t "$qt_theme_dir" "$qt_theme_tmp"/GraphiteDark.{kvconfig,svg}
  )

  bprint "Installing sddm theme"
  sudo git clone https://github.com/keyitdev/sddm-flower-theme.git /usr/share/sddm/themes/sddm-flower-theme
  sudo cp /usr/share/sddm/themes/sddm-flower-theme/Fonts/* /usr/share/fonts/
  sudo cp "$SCRIPT_DIR/sddm/background.jpg" /usr/share/sddm/themes/sddm-flower-theme/Backgrounds/background.jpg
  sudo cp "$SCRIPT_DIR/sddm/theme.conf" /usr/share/sddm/themes/sddm-flower-theme/theme.conf
  sudo mkdir -p /etc/sddm.conf.d
  printf '%s\n' '[Theme]' 'Current=sddm-flower-theme' |
    sudo tee /etc/sddm.conf.d/90-dotfiles-theme.conf >/dev/null

  bprint "Linking dotfiles"
  stow --dir="$SCRIPT_DIR" --target="$HOME" home

  bprint "Setting shell to zsh"
  sudo chsh -s "$(which zsh)" "${SUDO_USER:-$USER}"

  bprint "Wrapping up"
  sudo systemctl enable sddm.service

  gprint "All done! Reboot your system and enjoy."
}

main </dev/tty
