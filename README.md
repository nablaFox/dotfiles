# dotfiles

![first screenshot](docs/screen_1.png)

![second screenshot](docs/screen_2.png)

![third screenshot](docs/screen_3.png)

- Window System: [Xorg](https://www.x.org/)
- Display Manager: [sddm](https://github.com/sddm/sddm)
- Window Manager: [i3](https://github.com/i3/i3)
- Compositor: [picom](https://github.com/yshui/picom)
- Top Bar: [eww](https://github.com/elkowar/eww)
- App Launcher: [rofi](https://github.com/davatorium/rofi)
- Notification Daemon: [dunst](https://dunst-project.org/)
- Terminal Emulator: [kitty](https://sw.kovidgoyal.net/kitty/)
- Shell: [zsh](https://www.zsh.org/)
- File Manager: [Ranger](https://ranger.fm/)
- Editor: [Neovim](https://neovim.io/)
- GTK Theme: [Graphite Dark](https://github.com/vinceliuice/Graphite-gtk-theme)
- Qt Theme: [GraphiteDark for Kvantum](https://github.com/vinceliuice/Graphite-kde-theme/tree/main/Kvantum/Graphite)

See [packages.txt](packages.txt) for dependencies and [home/](home/) for configs.

## Installation

> [!CAUTION]
> The following script is intended to be run after a minimal Arch installation. <br>

```bash
curl -fsSL https://raw.githubusercontent.com/nablaFox/dotfiles/main/install.sh | bash
```

Give [install.sh](https://github.com/nablaFox/dotfiles/blob/main/install.sh) a
quick read before running it.

## Keybindings

|Keys|Action|
|:----|:----|
|<kbd>Win</kbd> + <kbd>Q</kbd>|Close active/focused window|
|<kbd>Win</kbd> + <kbd>J</kbd>|Focus down|
|<kbd>Win</kbd> + <kbd>K</kbd>|Focus up|
|<kbd>Win</kbd> + <kbd>H</kbd>|Focus left|
|<kbd>Win</kbd> + <kbd>L</kbd>|Focus right|
|<kbd>Alt</kbd> + <kbd>V</kbd>|Split horizontally|
|<kbd>Alt</kbd> + <kbd>H</kbd>|Split vertically|
|<kbd>Alt</kbd> + <kbd>Return</kbd>|Toggle fullscreen|
|<kbd>Win</kbd> + <kbd>Y</kbd>|Save current layout|
|<kbd>Win</kbd> + <kbd>T</kbd>|Restore saved layout|
|<kbd>Win</kbd> + <kbd>n</kbd>|Switch to workspace n|
|<kbd>Win</kbd> + <kbd>Shift</kbd> + <kbd>n</kbd>|Move focused window to workspace n|
|<kbd>Win</kbd> + <kbd>Space</kbd>|Toggle between tiling/floating|
|<kbd>Win</kbd> + <kbd>I</kbd>|Lock screen|
|<kbd>Win</kbd> + <kbd>O</kbd>|Open top bar|
|<kbd>Win</kbd> + <kbd>P</kbd>|Close top bar|
|<kbd>Win</kbd> + <kbd>Return</kbd>|Open kitty|
|<kbd>Win</kbd> + <kbd>V</kbd>|Open Neovim|
|<kbd>Win</kbd> + <kbd>E</kbd>|Open Ranger|
|<kbd>Win</kbd> + <kbd>C</kbd>|Open Chromium|
|<kbd>Win</kbd> + <kbd>D</kbd>|Open app launcher|
|<kbd>Win</kbd> + <kbd>X</kbd>|Open screenshot menu|
|<kbd>Win</kbd> + <kbd>Z</kbd>|Open power menu|
|<kbd>Win</kbd> + <kbd>Escape</kbd>|Exit from i3 session|

To edit/add/see other keybindings, check `~/.config/i3` or run `cfi`.

## Version control

Setup clones this repo into `~/.dotfiles` and uses 
[GNU Stow](https://www.gnu.org/software/stow) to symlink 
configs from `~/.dotfiles/home` into your home directory.

To make these dotfiles your own and track changes, follow these
steps:

1. Set the remote:

```sh
dots remote set-url origin git@github.com:you/dotfiles.git
```

2. Make some changes locally:

```sh
nv ~/.zshrc
```

3. Stage, commit, push:

```sh
dots add home/.zshrc
dots commit -m "updated zshrc"
dots push origin main
```

4. Set `REPO` in [`install.sh`](install.sh) to `you/dotfiles`, then commit and push.
   For fresh installs, run [this command](#installation) with your repo in its URL.

If you already have a working installation and just want to restore configs,
clone and stow them:

```sh
git clone git@github.com:you/dotfiles.git ~/.dotfiles
stow --dir="$HOME/.dotfiles" --target="$HOME" home
```

`dots` is short for `git -C "$HOME/.dotfiles"`. See all aliases in `~/.zshrc`
or run `cfz`.

### Credits

- [Keyitdev](https://github.com/Keyitdev/dotfiles)
- [rusty-electron](https://github.com/rusty-electron/dotfiles)
- [gh0stzk](https://github.com/gh0stzk/dotfiles)
