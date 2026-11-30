# :gear: Dotfiles

Personal [dotfiles](https://github.com) managed with [`chezmoi`](https://chezmoi.io), tailored for [**Arch Linux**](https://archlinux.org) with conditional support for **Wayland (Sway)**, **X11 (bspwm)**, and **headless** environments.

---

## :blue_book: Stack & Components

| Category                 | Wayland                                                                                                | X11                                                               | Shared / Terminal                                                               |
| :----------------------- | :----------------------------------------------------------------------------------------------------- | :---------------------------------------------------------------- | :------------------------------------------------------------------------------ |
| **Window Manager**       | [**Sway**](https://swaywm.org) (modular modes & systemd units)                                         | [**bspwm**](https://github.com) + [**sxhkd**](https://github.com) | —                                                                               |
| **Status Bar**           | [**Waybar**](https://github.com)                                                                       | [**Polybar**](https://github.com)                                 | —                                                                               |
| **Notifications**        | [**Mako**](https://github.com)                                                                         | [**Dunst**](https://dunst-project.org)                            | —                                                                               |
| **Compositor / Display** | Native + [**wluma**](https://github.com) + [**wob**](https://github.com) + [**kanshi**](https://sr.ht) | [**Picom**](https://github.com)                                   | —                                                                               |
| **Wallpaper Daemon**     | [**awww**](https://github.com) (with auto-monochrome generator)                                        | `feh` / `Xresources`                                              | —                                                                               |
| **Terminal**             | [**Foot**](https://codeberg.org) (client/server)                                                       | —                                                                 | [**Alacritty**](https://alacritty.org)                                          |
| **Multiplexer**          | —                                                                                                      | —                                                                 | [**Zellij**](https://zellij.dev) (`zjstatus`) or [**Tmux**](https://github.com) |
| **Shell**                | —                                                                                                      | —                                                                 | [**Zsh**](https://zsh.org) ([Oh My Zsh](https://ohmyz.sh)) and Bash             |
| **Editor**               | —                                                                                                      | —                                                                 | [**Neovim**](https://neovim.io) ([LazyVim](https://lazyvim.org))                |
| **File Manager**         | [**PCManFM**](https://archlinux.org)                                                                   | [**Thunar**](https://xfce.org)                                    | [**Yazi**](https://github.io)                                                   |
| **App Launcher**         | —                                                                                                      | —                                                                 | [**Rofi**](https://github.com)                                                  |
| **Audio / Music**        | —                                                                                                      | —                                                                 | [**MPD**](https://musicpd.org) + [**Cava**](https://github.com) + `pulsemixer`  |

---

## :sparkles: Key Features

- **Environment-Aware Deployment (`.chezmoi.toml.tmpl` & `.chezmoiignore.tmpl`)**:
  - Prompts once on `chezmoi init` for `GUI` mode (`wayland`, `xorg`, or `none`), `colorscheme` (e.g., `dracula`, `tokyonight`), `editor`, font size, and powerline separators.
  - Automatically ignores configs and scripts for tools not installed in `$PATH` via `lookPath` rules in `.chezmoidata/configurations.toml`.
- **Declarative External Assets (`.chezmoiexternal.toml`)**:
  - Automatically fetches and updates Oh My Zsh, `zsh-autosuggestions`, `F-Sy-H`, and Zellij WASM plugins (`zjstatus`, `zellij-forgot`, `room`, `zellij-workspace`, `zellij-newtab-plus`).
- **Modular Sway Architecture**:
  - Split into `config.d/`, `definitions.d/`, themes, user `systemd` services, and 7 dedicated modes (`default`, `mouse`, `recording`, `resize`, `scratchpad`, `screenshot`, `shutdown`).
- **Custom XKB Layout**:
  - Includes a custom Russian XKB layout (`custom_ru`)
- **Scripts (`~/.local/scripts`)**
  - Automation helpers for dynamic workspaces
  - Screen recording
  - `x0.at` screenshot uploads
  - monochrome wallpaper generation
  - Zellij session management.

---

## :rocket: Installation

### 1. Install Dependencies (Arch Linux)

Full package lists are provided in `external/packages-list` (Wayland/Sway) and `home/.chezmoidata/packages.yaml` (X11/bspwm):

```bash
# Wayland / Sway setup
paru -S --needed - < ~/.local/share/chezmoi/external/packages-list
```

### 2. Initialize & Apply with `chezmoi`

```bash
# Preview changes before applying
chezmoi init <Your name>
chezmoi diff

# Apply dotfiles
chezmoi apply -v
```

### 3. System-Level Configs (Optional)

Because `.chezmoiroot` is set to `home`, files in `etc/` and `external/` are not applied automatically:

```bash
sudo cp ~/.local/share/chezmoi/etc/sddm.conf /etc/sddm.conf
sudo cp ~/.local/share/chezmoi/etc/pamac.conf /etc/pamac.conf
```

---

## :ocean: Wayland (`Sway`) Hotkeys

> Full definitions: `~/.config/sway/modes/`

### General & Applications

| Keybinding                        | Action                                                 |
| :-------------------------------- | :----------------------------------------------------- |
| `Super + a`                       | Open terminal (`Alacritty`)                            |
| `Super + f`                       | Launch Firefox                                         |
| `Super + d`                       | Open application launcher (`Rofi`)                     |
| `Super + Shift + d`               | Switch to first empty workspace & open launcher        |
| `Super + Shift + p`               | Open clipboard history (`cliphist` + `Rofi`)           |
| `Super + Shift + q`               | Kill focused window                                    |
| `Super + Shift + c`               | Reload Sway configuration                              |
| `Super + Shift + b`               | Toggle Waybar visibility (`Alt + Shift + b` to reload) |
| `Super + w` / `Super + Shift + w` | Next / previous wallpaper                              |
| `Super + Shift + i`               | Toggle idle inhibitor                                  |

### Navigation, Workspaces & Layouts

| Keybinding                              | Action                                           |
| :-------------------------------------- | :----------------------------------------------- |
| `Super + h/j/k/l` (or `Arrows`)         | Move focus                                       |
| `Super + Shift + h/j/k/l`               | Move focused window                              |
| `Super + Alt + h/j/k/l`                 | Move workspace to output                         |
| `Super + 1..5`                          | Switch to workspace `1..5`                       |
| `Super + Shift + 1..5`                  | Move container to workspace `1..5`               |
| `Super + n` / `Super + Shift + n`       | Switch to / move window to first empty workspace |
| `Super + Tab`                           | Switch to last used workspace (`back_and_forth`) |
| `Super + b` / `Super + v`               | Split horizontal / vertical                      |
| `Super + s` / `Super + t` / `Super + e` | Stacking / tabbed / toggle split layout          |
| `Super + Shift + f`                     | Toggle fullscreen                                |
| `Super + Shift + Space`                 | Toggle floating (`Super + Space` toggles focus)  |
| `Super + [` / `Super + ]`               | Move window to scratchpad / cycle scratchpad     |

### Sway Modes

| Trigger             | Mode           | Controls                                                                                                                                                                   |
| :------------------ | :------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Print`             | **Screenshot** | `o`/`p`/`w`/`a`: Copy output/area/window/active to clipboard<br>`+Ctrl`: Open in `Swappy` editor<br>`+Shift`: Upload to `x0.at` & copy URL<br>`t`: 3s delayed area capture |
| `Super + Shift + r` | **Recording**  | `r`: Record screen (`wf-recorder`)<br>`Shift + r`: Record with audio<br>`Super + Esc` (global): Stop recording                                                             |
| `Super + r`         | **Resize**     | `h/j/k/l` (`+Shift` for 50px): Resize container<br>`-` / `+`: Adjust inner gaps                                                                                            |
| `Super + Shift + m` | **Mouse**      | `h/j/k/l` (`+Shift` for fast): Move cursor<br>`s` / `d` / `f`: Left / Middle / Right click<br>`r` / `v`: Scroll up / down                                                  |
| `Super + Shift + e` | **Power**      | `e`: Logout • `u`: Suspend • `s`: Shutdown • `r`: Reboot                                                                                                                   |

---

## :desktop_computer: X11 (`bspwm` + `sxhkd`) Hotkeys

> Full definitions: `~/.config/sxhkd/sxhkdrc`

| Keybinding                              | Action                                              |
| :-------------------------------------- | :-------------------------------------------------- |
| `Super + t` / `Super + Shift + t`       | Open `Alacritty` / `Alacritty` with `tmux`          |
| `Super + d` / `Super + Shift + d`       | Rofi `drun` / `run` launcher                        |
| `Super + q` / `Super + Shift + q`       | Close / kill focused node                           |
| `Super + h/j/k/l`                       | Focus node (`west`, `south`, `north`, `east`)       |
| `Super + Alt + h/j/k/l`                 | Expand window (`+Shift` to contract)                |
| `Super + 1..9` / `Super + Shift + 1..9` | Switch desktop / send node to desktop `1..9`        |
| `Super + Space` / `f` / `w`             | Set node state: `tiled` / `fullscreen` / `floating` |
| `Super + x`                             | Pick screen color (`xcolor-pick`)                   |
| `Super + Alt + w`                       | Set random wallpaper                                |
| `Super + Shift + b`                     | Toggle Polybar                                      |
| `Super + Shift + c`                     | Switch keyboard layout                              |
| `Shift + Print`                         | Take screenshot (`Flameshot`)                       |
| `Super + Shift + u` / `Super + u`       | Reload `bspwm` / reload `sxhkd`                     |

---

## :framed_picture: Gallery

![gallery 1](demo/1.png)
![gallery 2](demo/2.png)
![gallery 3](demo/3.png)
![gallery 4](demo/4.png)

---

## :page_facing_up: License

Licensed under the [LICENSE](LICENSE) file.
