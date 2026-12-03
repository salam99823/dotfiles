# 🌊 Sway Configuration (`~/.config/sway`)

Modular [Sway](https://swaywm.org) window manager configuration managed via `chezmoi`, featuring dynamic theme injection, user `systemd` service orchestration, native `swayidle` power management, and modal keybindings.

---

## 🏗️ Configuration Architecture & Load Order

`config.tmpl` renders `~/.config/sway/config` and includes modules in the following order:

```text
~/.config/sway/
├── config                  # Entrypoint rendered from config.tmpl
├── definitions.d/          # 1. Variables, commands & daemon definitions
│   ├── 01-default.conf     #    Terminals, launchers, audio/brightness, screenshot & lock commands
│   └── 10-autostart.conf   #    Systemd service starters & background daemons
├── config.d/               # 2. Input, window rules & autostart execution
│   ├── 10-input.conf       #    Keyboard (us, custom_ru + CapsLock toggle) & touchpad
│   ├── 98-application-defaults.conf # Smart gaps, floating rules, XWayland titles
│   └── 99-autostart.conf   #    Executes systemd units (exec) and reloadable daemons (exec_always)
├── themes/                 # 3. Colorscheme (selected via chezmoi .colorscheme)
│   └── dracula.conf        #    Base16 palette, window borders, GTK/icon/cursor/Kvantum vars
└── modes/                  # 4. Keybindings & modal submaps
    ├── default             #    Core navigation, workspaces, layouts, media keys
    ├── mouse               #    Keyboard-driven cursor movement, clicks & scroll
    ├── recording           #    Screen recording via wf-recorder
    ├── resize              #    Container resizing & gap adjustments
    ├── scratchpad          #    Scratchpad send/cycle bindings
    ├── screenshot          #    Clipboard, Swappy editor, x0.at upload, delayed capture
    └── shutdown            #    Power menu (lock, logout, suspend, shutdown, reboot)
```

---

## ⚙️ User `systemd` Services (`~/.config/systemd/user`)

Sway integrates with `systemd --user` (`sway.service` + `sway-session.target`) and automatically starts installed daemons via `definitions.d/10-autostart.conf`:

| Unit                       | Purpose                                                                                                  |
| :------------------------- | :------------------------------------------------------------------------------------------------------- |
| **`sway.service`**         | Manages the Sway session lifecycle and exports `SWAYSOCK`, `WAYLAND_DISPLAY`, `DISPLAY`, and `I3SOCK`.   |
| **`swayidle.service`**     | Runs `swayidle -w` using `~/.config/swayidle/config` for idle dimming, locking, DPMS, and battery sleep. |
| **`awww.service`**         | Wayland wallpaper daemon (`awww-daemon`).                                                                |
| **`foot-server.service`**  | Background `foot --server` daemon for instant terminal launches.                                         |
| **`way-displays.service`** | Automatic display layout, resolution, and scaling manager.                                               |
| **`sworkstyle.service`**   | Dynamically renames workspaces with application icons.                                                   |
| **`pcmanfm.service`**      | Background daemon for automounting removable media.                                                      |

_(Additional units enabled dynamically if installed: `waybar`, `mako`, `wob`, `swayrd`, `poweralertd`, and `idlehack`.)_

---

## ⏱️ Idle & Power Timeouts (`~/.config/swayidle/config`)

Managed by `swayidle.service`:

| Idle Time           | Action                                                  | Resume Action               |
| :------------------ | :------------------------------------------------------ | :-------------------------- |
| **4 min** (`240s`)  | Save & dim screen brightness to `10` (`brightnessctl`)  | Restore previous brightness |
| **5 min** (`300s`)  | Lock screen (`swaylock` + `grim` blur via `$locking`)   | —                           |
| **10 min** (`600s`) | Turn displays off (`output * dpms off`)                 | Turn displays back on       |
| **15 min** (`900s`) | Suspend system when on **battery** (`Discharging`) only | —                           |
| **Before Sleep**    | Pause media playback (`playerctl pause`)                | —                           |

---

## ⌨️ Custom Modes Reference

### 1. Screenshot Mode (`Print`)

| Key                           | Action                                                                                      |
| :---------------------------- | :------------------------------------------------------------------------------------------ |
| `o` / `p` / `w` / `a`         | Capture **O**utput / **P**icked area / **W**indow / **A**ctive window directly to clipboard |
| `Ctrl + o` / `p` / `w` / `a`  | Capture and open in **Swappy** annotation editor                                            |
| `Shift + o` / `p` / `w` / `a` | Capture, upload to **`x0.at`**, and copy URL to clipboard                                   |
| `t`                           | **3-second delayed** area capture into Swappy (for menus/tooltips)                          |
| `Esc` / `Return` / `Print`    | Exit mode                                                                                   |

### 2. Recording Mode (`Super + Shift + r`)

| Key                       | Action                                                               |
| :------------------------ | :------------------------------------------------------------------- |
| `r` / `o`                 | Record selected **r**egion (`slurp`) or focused **o**utput (`.webm`) |
| `Shift + r` / `Shift + o` | Record selected region or focused output **with audio** (`.mp4`)     |
| `Super + Esc` _(global)_  | Stop active recording (`$recorder stop`)                             |

### 3. Resize Mode (`Super + r`)

| Key                                 | Action                                                           |
| :---------------------------------- | :--------------------------------------------------------------- |
| `h` / `j` / `k` / `l` _(or Arrows)_ | Resize focused container by `10px` (`+Shift` for `50px`)         |
| `-` / `+` / `=`                     | Decrease / increase / reset (`1px`) current workspace inner gaps |

### 4. Mouse Mode (`Super + Shift + m`)

| Key                                 | Action                                                                    |
| :---------------------------------- | :------------------------------------------------------------------------ |
| `h` / `j` / `k` / `l` _(or Arrows)_ | Move cursor by `20px` (`+Shift` for `100px`, `+Ctrl` for `5px` precision) |
| `s` / `d` / `f`                     | Left / Middle / Right mouse button click (press & release)                |
| `r` / `v`                           | Scroll wheel up / down                                                    |

### 5. Power Mode (`Super + Shift + e`)

| Key | Action                                |
| :-- | :------------------------------------ |
| `l` | Lock screen (`~/.local/scripts/lock`) |
| `e` | Exit Sway session (`swaymsg exit`)    |
| `u` | Suspend (`systemctl suspend`)         |
| `s` | Power off (`systemctl poweroff`)      |
| `r` | Reboot (`systemctl reboot`)           |

---

## 🎨 Customization Tips

- **Theme Switching**: Change `colorscheme` in `~/.config/chezmoi/chezmoi.toml` (e.g., `"dracula"`) and run `chezmoi apply` to update `config.tmpl` and theme variables (`$gtk-theme`, `$icon-theme`, `$cursor-theme`, `$kvantum-theme`).
- **Self-Documenting Keybindings**: Comments formatted as `## Category // Action // Key ##` in `modes/*` are automatically parsed into JSON by `~/.local/scripts/sbdp.py` for keybinding cheat-sheet menus.
