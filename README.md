## dotfiles

![first screenshot](docs/screen_1.png)

![second screenshot](docs/screen_2.png)

![third screenshot](docs/screen_3.png)

- Window System: [Xorg](https://www.x.org/)
- Window Manager: [i3](https://github.com/i3/i3)
- Display Manager: [sddm](https://github.com/sddm/sddm)
- Shell: [zsh](https://www.zsh.org/)
- Terminal Emulator: [kitty](https://sw.kovidgoyal.net/kitty/)
- Top bar: [eww](https://github.com/elkowar/eww)
- App launcher: [rofi](https://github.com/davatorium/rofi)
- GTK Theme: [Graphite Dark](https://github.com/vinceliuice/Graphite-gtk-theme)
- Qt Theme: [GraphiteDark for Kvantum](https://github.com/vinceliuice/Graphite-kde-theme/tree/main/Kvantum/Graphite)

Check [packages.txt](packages.txt) for all dependencies and the
[home/](home/) directory for the actual config files.

### Installation

> [!CAUTION]
> The following script is intended to be run after a minimal Arch installation. <br>

```bash
curl -fsSL https://raw.githubusercontent.com/nablaFox/dotfiles/main/install.sh | bash
```

As always, read the [install script](https://github.com/nablaFox/dotfiles/blob/main/install.sh) 
before running it. I've kept it short and easy to follow.

### Keybindings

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
|<kbd>Win</kbd> + <kbd>I</kbd>|Lock the screen|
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

### Version control

During installation, this repository is cloned into `~/.dotfiles`, and [GNU
Stow](https://www.gnu.org/software/stow) creates symbolic links from your home
directory to the configuration files inside `~/.dotfiles/home`.

To make these dotfiles your own and keep track of your changes follow these
steps:

1. Set your own remote:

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

4. On a fresh system, set `repo` to your fork's `owner/repo` and run the installer.

```bash
repo=you/dotfiles
curl -fsSL "https://raw.githubusercontent.com/$repo/main/install.sh" |
  bash -s -- "$repo"
```

If you already have a working installation and just want to restore your config
files, clone and stow them:

```sh
git clone git@github.com:you/dotfiles.git ~/.dotfiles
stow --dir="$HOME/.dotfiles" --target="$HOME" home
```

The `dots` alias is simply shorthand for `git -C "$HOME/.dotfiles"`. For a full
list of aliases, see `~/.zshrc` (or open it with `cfz`).

### Credits

- [Keyitdev](https://github.com/Keyitdev/dotfiles)
- [rusty-electron](https://github.com/rusty-electron/dotfiles)
- [gh0stzk](https://github.com/gh0stzk/dotfiles)
