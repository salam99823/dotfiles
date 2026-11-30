# 🛠️ Local Binaries & Scripts (`~/.local`)

Custom CLI launchers (`~/.local/bin`) and automation scripts (`~/.local/scripts`) managed via `chezmoi`.

> **Note:** In `chezmoi`, `home/dot_local/exact_scripts` maps to `~/.local/scripts` (or `~/.local/bin` depending on your environment rules in `.chezmoiignore.tmpl`, which automatically excludes Wayland-only or X11-only scripts based on your `GUI` setting).

---

## 📦 Binaries (`~/.local/bin`)

User-facing CLI tools and project runners added to `$PATH`.

| Command     | Usage                                         | Description                                                                                                                                                         | Dependencies              |
| :---------- | :-------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------ | :------------------------ |
| **`jv`**    | `jv {build\|run} [ClassName]`                 | Compiles all `.java` sources in `src/` (or `.`) into `out/production/<project>` and runs the target class (defaults to `Main`). Supports paths like `com/app/Main`. | `javac`, `java`           |
| **`pas`**   | `pas {build\|run} [file.pas]`                 | Compiles and runs PascalABC.NET `.pas` files via Wine (`pabcnetc.exe`), suppressing noisy Wine debug logs. Defaults to `Program.pas`.                               | `wine`, `PascalABC.NET`   |
| **`zj`**    | `zj [p\|r\|c\|exec\|run\|build\|test\|check]` | Unified CLI entrypoint for Zellij session management (`zj-session`), fuzzy command execution (`zj-exec`), and floating project runners (`zj-run`).                  | `zellij`, `fzf`           |
| **`renpy`** | `renpy [launcher\|gui\|doc] [args]`           | Wrapper around the local Ren'Py SDK (`~/Projects/renpy-8.5.2-sdk/renpy.sh`) with shortcuts for `launcher`, `gui`, and `doc`.                                        | `renpy` SDK               |
| **`neo`**   | `neo`                                         | Launches `neo` digital rain with preset cyan Greek character styling.                                                                                               | `neo` (`cmatrix-neo-git`) |

---

## ⚙️ Scripts (`~/.local/scripts`)

###  Zellij Workflow

| Script           | Description                                                                                                                                                                                                         | Dependencies                    |
| :--------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | :------------------------------ |
| **`zj-session`** | Interactive `fzf` session and workspace switcher. Lists active/exited sessions (`zj`), or creates/switches to sessions with the `editor` layout for `~/Projects` (`zj p`), `~/Refs` (`zj r`), or dotfiles (`zj c`). | `zellij`, `fzf`                 |
| **`zj-exec`**    | Fuzzy command palette inside Zellij. Auto-suggests `cargo` or `jv` commands based on project files, caches the last run command per directory (`~/.cache/zj-last-exec`), and runs it in a floating pane.            | `zellij`, `fzf`                 |
| **`zj-run`**     | Runs `cargo` or `jv` (`run`, `build`, `test`, `check`) in a floating Zellij pane. Re-runs the cached command from `zj-exec` when invoked as `zj run` with no arguments.                                             | `zellij`, `cargo` / `jv`        |
| **`zj-preview`** | `fzf` preview helper for `zj-session` showing directory path, Git branch/dirty count, recent commits, and directory tree.                                                                                           | `git`, `eza` (fallback: `find`) |

### 🖥️ Window Manager & Display (Wayland / X11)

| Script                         | Scope | Description                                                                                                                                                                   | Dependencies                                   |
| :----------------------------- | :---- | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :--------------------------------------------- |
| **`first-empty-workspace.py`** | Sway  | Finds the lowest-numbered empty workspace (`1..10`) and switches to it (`-s` / `--switch`), moves the focused container (`-m` / `--move`), or both.                           | `python-i3ipc`                                 |
| **`scale`**                    | Sway  | Adjusts focused output scaling (`up`, `down`, `default`, or prints current scale) via `way-displays` or `swaymsg`.                                                            | `jq`, `bc`, `way-displays`                     |
| **`type-to-app`**              | Sway  | Focuses a window matching a Sway criteria (`$1`), types text via `wtype`, and restores focus to the previously active window.                                                 | `jq`, `wtype`                                  |
| **`scratchpad`**               | Sway  | Outputs JSON status (window count and `app_id \| title` tooltip) of `__i3_scratch` for Waybar.                                                                                | `jq`                                           |
| **`recorder`**                 | Sway  | Interactive region screen recorder (`slurp` + `wf-recorder`) with a 3-second countdown and Waybar signal updates. Pass `-a` to record `.mp4` with audio; defaults to `.webm`. | `wf-recorder`, `slurp`, `jq`, `notify-send`    |
| **`screenshot-notify`**        | Both  | Watches `$XDG_SCREENSHOTS_DIR` (default: `~/Screenshots`) and sends desktop notifications when new files are created.                                                         | `inotify-tools`, `notify-send`                 |
| **`switch_wallpaper`**         | Both  | Cycles wallpapers (`next`/`+`, `prev`/`-`, `default`) from `~/.config/Wallpaper/`, saving state to `~/.config/bg`. Uses `awww` (or `swaybg`) on Wayland and `feh` on Xorg.    | `awww` / `swaybg` / `feh`                      |
| **`sunset`**                   | Sway  | Manages `wlsunset` night-light gamma correction (`on`, `off`, `toggle`, `check`) with GeoIP fallback and outputs JSON for Waybar.                                             | `wlsunset`, `curl`, `jq`                       |
| **`wluma`**                    | Sway  | Toggles the `wluma.service` user unit for adaptive screen brightness and reports status JSON to Waybar.                                                                       | `wluma`, `systemd`                             |
| **`toggle-bar`**               | X11   | Toggles Polybar visibility and adjusts `bspwm` top padding (`0` vs `24`).                                                                                                     | `polybar`, `bspc`                              |
| **`xcolor-pick`**              | X11   | Picks a hex color under the cursor with `gpick`, copies it to the X11 clipboard, and shows a color swatch notification.                                                       | `gpick`, `imagemagick`, `xclip`, `notify-send` |

### 🔊 Hardware, Audio & Input

| Script                | Scope | Description                                                                                                                                   | Dependencies             |
| :-------------------- | :---- | :-------------------------------------------------------------------------------------------------------------------------------------------- | :----------------------- |
| **`brightness`**      | Both  | Increases or decreases screen brightness (`up` / `down`) by 3% steps (clamping at minimum raw value `1`) and outputs the current percentage.  | `brightnessctl`, `bc`    |
| **`volume`**          | Both  | Controls audio volume (`--up`, `--down`, `--toggle`) via `pamixer` with replaceable desktop notifications (`--replace=69`).                   | `pamixer`, `notify-send` |
| **`keyboard`**        | Sway  | Syncs Sway's `xkb_layout` and `xkb_variant` from `localectl status`.                                                                          | `systemd` (`localectl`)  |
| **`change_language`** | X11   | Toggles X11 keyboard layout between `us` and `ru`.                                                                                            | `setxkbmap`              |
| **`zelda-battery`**   | Both  | Renders battery capacity and charging state from `/sys/class/power_supply/BAT*` as Legend of Zelda Nerd Font hearts (`--test` prints 1–100%). | `bash`, Nerd Font        |

### 📊 Waybar Modules, Daemons & CLI Utilities

| Script               | Scope | Description                                                                                                                                                                                    | Dependencies                                   |
| :------------------- | :---- | :--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :--------------------------------------------- |
| **`waybar-signal`**  | Sway  | Sends `SIGRTMIN+N` signals to refresh custom Waybar modules (`playerctl`, `sunset`, `scratchpad`, `recorder`, `clipboard`, `zeit`, `dnd`, `adaptive-brightness`, `valent`, `idle`, `weather`). | `procps-ng` (`pidof`, `pkill`)                 |
| **`do_not_disturb`** | Both  | Toggles Do Not Disturb mode (`dunstctl` on X11; `makoctl` on Wayland with `status`/`restore` support for Waybar).                                                                              | `dunst` or `mako`                              |
| **`valent.py`**      | Both  | Queries `ca.andyholmes.Valent` over D-Bus and outputs JSON with phone battery level, charging state, and signal strength for Waybar.                                                           | `python-dbus`, `valent`                        |
| **`weather.py`**     | Both  | Fetches localized weather data from `manjaro-sway.download/weather` using `~/.config/weather.cfg`.                                                                                             | `python-requests`                              |
| **`sbdp.py`**        | Sway  | Sway Binding Docs Parser: recursively parses Sway config `include`s and `## Category // Action // Key ##` comments into JSON.                                                                  | `python3`                                      |
| **`fzf-preview`**    | Both  | Universal `fzf` previewer supporting syntax-highlighted text (`bat`), directories (`eza`), images (`kitty icat`/`chafa`), archives (`ouch`), and hex dumps (`hexyl`).                          | `bat`, `eza`, `chafa`/`kitty`, `ouch`, `hexyl` |
| **`once`**           | Both  | Singleton process wrapper using `flock` (`~/.local/state/once.lock`) that terminates any existing instance before launching a new command.                                                     | `util-linux` (`flock`), `lsof`                 |
