# :gear: Dotfiles

Personal [dotfiles](https://github.com) managed with [`chezmoi`](https://chezmoi.io), tailored for [**Arch Linux**](https://archlinux.org) with conditional support for **Wayland (Sway)**, **X11 (bspwm)**, and **headless** environments.

---

## 📚 Documentation Hub

Detailed guides, keybinding references, and script manuals are organized by component:

| Guide                                                          | Path                     | What's Inside                                                                                                          |
| :------------------------------------------------------------- | :----------------------- | :--------------------------------------------------------------------------------------------------------------------- |
| [**🌊 Sway Configuration**](home/dot_config/sway/README.md)    | `~/.config/sway`         | Modular config load order, user `systemd` services, `swayidle` timeouts, themes, and all 7 custom modes.               |
| [** Zellij Configuration**](home/dot_config/zellij/README.md) | `~/.config/zellij`       | `unlock-first` keybinds, `zjstatus` / `zjforgot` / `zjroom` WASM plugins, custom layouts, and `zj` integration.        |
| [**💤 Neovim Configuration**](home/dot_config/nvim/README.md)  | `~/.config/nvim`         | LazyVim v8 extras, `blink.cmp`, `conform.nvim` formatters, `dial.nvim` rules, transparent themes, and custom mappings. |
| [**🛠️ Local Binaries & Scripts**](home/dot_local/README.md)    | `~/.local/{bin,scripts}` | Reference manual for CLI runners (`jv`, `pas`, `zj`, `renpy`) and ~30 Wayland/X11/Waybar automation scripts.           |
| [**🔧 External & System Configs**](external/README.md)         | `external/` & `etc/`     | Manual setup steps for Arch package lists, SDDM theme & avatar, Pamac, and `zapret` / `byedpi` DPI bypass.             |

---

## :blue_book: Stack & Components

| Category                 | Wayland                                                                                                | X11                                                               | Shared / Terminal                                                                                            |
| :----------------------- | :----------------------------------------------------------------------------------------------------- | :---------------------------------------------------------------- | :----------------------------------------------------------------------------------------------------------- |
| **Window Manager**       | [**Sway**](https://swaywm.org) ([docs](home/dot_config/sway/README.md))                                | [**bspwm**](https://github.com) + [**sxhkd**](https://github.com) | —                                                                                                            |
| **Status Bar**           | [**Waybar**](https://github.com)                                                                       | [**Polybar**](https://github.com)                                 | —                                                                                                            |
| **Notifications**        | [**Mako**](https://github.com)                                                                         | [**Dunst**](https://dunst-project.org)                            | —                                                                                                            |
| **Compositor / Display** | Native + [**wluma**](https://github.com) + [**wob**](https://github.com) + [**kanshi**](https://sr.ht) | [**Picom**](https://github.com)                                   | —                                                                                                            |
| **Wallpaper Daemon**     | [**awww**](https://github.com) (with auto-monochrome generator)                                        | `feh` / `Xresources`                                              | —                                                                                                            |
| **Terminal**             | [**Foot**](https://codeberg.org) (client/server)                                                       | —                                                                 | [**Alacritty**](https://alacritty.org)                                                                       |
| **Multiplexer**          | —                                                                                                      | —                                                                 | [**Zellij**](https://zellij.dev) ([docs](home/dot_config/zellij/README.md)) & [**Tmux**](https://github.com) |
| **Shell**                | —                                                                                                      | —                                                                 | [**Zsh**](https://zsh.org) ([Oh My Zsh](https://ohmyz.sh)) & Bash                                            |
| **Editor**               | —                                                                                                      | —                                                                 | [**Neovim**](https://neovim.io) ([docs](home/dot_config/nvim/README.md))                                     |
| **File Manager**         | [**PCManFM**](https://archlinux.org)                                                                   | [**Thunar**](https://xfce.org)                                    | [**Yazi**](https://github.io)                                                                                |
| **App Launcher**         | —                                                                                                      | —                                                                 | [**Rofi**](https://github.com)                                                                               |
| **Audio / Music**        | —                                                                                                      | —                                                                 | [**MPD**](https://musicpd.org) + [**Cava**](https://github.com) + `pulsemixer`                               |

---

## :sparkles: Key Features

- **Environment-Aware Deployment (`home/.chezmoi.toml.tmpl` & `home/.chezmoiignore.tmpl`)**:
  - Prompts once on `chezmoi init` for `GUI` mode (`wayland`, `xorg`, or `none`), `colorscheme` (e.g., `dracula`, `tokyonight`), `editor`, font size, and powerline separators.
  - Automatically ignores configs and scripts for tools not installed in `$PATH` via `lookPath` rules in `home/.chezmoidata/configurations.toml`.
- **Declarative External Assets (`home/.chezmoiexternal.toml`)**:
  - Automatically fetches and updates Oh My Zsh, `zsh-autosuggestions`, `F-Sy-H`, and Zellij WASM plugins (`zjstatus`, `zellij-forgot`, `room`, `zellij-workspace`, `zellij-newtab-plus`).
- **Modular Sway Architecture**:
  - Split into `config.d/`, `definitions.d/`, themes, user `systemd` services, native `swayidle` config, and 7 dedicated modes (`default`, `mouse`, `recording`, `resize`, `scratchpad`, `screenshot`, `shutdown`). See [Sway Docs](home/dot_config/sway/README.md).
- **Custom XKB Layout & Scripts (`~/.local/scripts`)**:
  - Includes a custom Russian XKB layout (`custom_ru`) and automation helpers for dynamic workspaces, blurred lockscreens (`grim` + `swaylock`), screen recording, `x0.at` screenshot uploads, monochrome wallpaper generation, and Zellij session management. See [Local Scripts Docs](home/dot_local/README.md).

---

## :rocket: Installation

### 1. Install Dependencies (Arch Linux)

Full package lists are provided in [`external/packages-list`](external/packages-list) (Wayland/Sway) and [`home/.chezmoidata/packages.yaml`](home/.chezmoidata/packages.yaml) (X11/bspwm):

```bash
# Wayland / Sway setup
paru -S --needed - < ~/.local/share/chezmoi/external/packages-list
```

### 2. Initialize & Apply with `chezmoi`

```bash
# Preview changes before applying
chezmoi init salam99823
chezmoi diff

# Apply dotfiles
chezmoi apply -v
```

### 3. System-Level Configs (Optional)

Because `.chezmoiroot` is set to `home`, files in `etc/` and `external/` are not applied automatically. See [`external/README.md`](external/README.md) for full setup instructions (`sddm`, `pamac`, `zapret`, `byedpi`).

---

## :ocean: Wayland (`Sway`) Hotkeys

> Full definitions & mode details: [`home/dot_config/sway/README.md`](home/dot_config/sway/README.md)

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
| `Super + Shift + r` | **Recording**  | `r` / `o`: Record region / focused output (`wf-recorder`)<br>`+Shift`: Record with audio<br>`Super + Esc` (global): Stop recording                                         |
| `Super + r`         | **Resize**     | `h/j/k/l` (`+Shift` for 50px): Resize container<br>`-` / `+` / `=`: Decrease / increase / reset (`1px`) inner gaps                                                         |
| `Super + Shift + m` | **Mouse**      | `h/j/k/l` (`+Shift` fast, `+Ctrl` fine 5px): Move cursor<br>`s` / `d` / `f`: Left / Middle / Right click<br>`r` / `v`: Scroll up / down                                    |
| `Super + Shift + e` | **Power**      | `l`: Lock screen • `e`: Logout • `u`: Suspend • `s`: Shutdown • `r`: Reboot                                                                                                |

---

## :desktop_computer: X11 (`bspwm` + `sxhkd`) Hotkeys

> Full definitions: [`home/dot_config/sxhkd/sxhkdrc`](home/dot_config/sxhkd/sxhkdrc)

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

### Wayland (`Sway` + `Zellij` + `Neovim`)

![Sway Neovim & Avante](demo/sway-1.png)
![Sway Zellij Keybindings](demo/sway-2.png)
![Sway Lazygit Workflow](demo/sway-3.png)
![Sway Zellij Session Preview](demo/sway-4.png)

### X11 (`bspwm` + `Polybar`)

![X11 Desktop 1](demo/1.png)
![X11 Desktop 2](demo/2.png)
![X11 Desktop 3](demo/3.png)
![X11 Desktop 4](demo/4.png)

---

## :page_facing_up: License

Licensed under the [LICENSE](LICENSE) file.
