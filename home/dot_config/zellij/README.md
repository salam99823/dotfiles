#  Zellij Configuration (`~/.config/zellij`)

Custom [Zellij](https://zellij.dev) terminal multiplexer setup managed via `chezmoi`, featuring an `unlock-first` keybinding workflow, custom WASM plugins (`zjstatus`, `zjforgot`, `zjroom`), and tight integration with `~/.local/bin/zj` helper scripts.

---

## 🧩 Plugins (`~/.config/zellij/plugins`)

WASM plugins are automatically fetched and updated every 7 days (`168h`) via `.chezmoiexternal.toml`:

| Alias          | Plugin                                          | Purpose                                                                                                                                                                                                                  |
| :------------- | :---------------------------------------------- | :----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **`zjstatus`** | [`dj95/zjstatus`](https://github.com)           | Custom top status bar showing session name, color-coded mode icon, tabs (`sync`/`fullscreen`/`floating` indicators), current `mpd` track, Zelda-heart battery status (`~/.local/scripts/zelda-battery`), and local time. |
| **`zjforgot`** | [`karimould/zellij-forgot`](https://github.com) | Floating searchable keybinding cheat sheet (`Alt + /`) with custom descriptions for global, normal, pane, tab, scroll, and session bindings.                                                                             |
| **`zjroom`**   | [`rvcas/room`](https://github.com)              | Case-insensitive fuzzy tab switcher (`Alt + w` or `f`) with quick-jump enabled.                                                                                                                                          |

---

## 📐 Layouts (`~/.config/zellij/layouts`)

Both layouts inherit `zellij-base-layout.kdl` (defined in `home/.chezmoitemplates/`), which provides the `zjstatus` bar, `editor` (`nvim`) and `explorer` (`yazi`) pane templates, tiled swap layouts (`vertical`, `horizontal`, `stacked`, `half-stacked`), and floating swap layouts (`staggered`, `enlarged`, `spread`):

| Layout                     | Usage                                              | Structure                                                                               |
| :------------------------- | :------------------------------------------------- | :-------------------------------------------------------------------------------------- |
| **`zjstatus`** _(default)_ | Standard terminal sessions                         | Main pane + an initial floating pane (`hide_floating_panes=false`) with `zjstatus` bar. |
| **`editor`**               | Project/config workspaces (`zj p`, `zj r`, `zj c`) | Opens a focused `nvim` pane (`editor` template) with `zjstatus` bar.                    |

---

## ⌨️ Keybindings (`unlock-first` Preset)

Zellij starts in **Locked** mode so terminal/Vim keys pass through uninterrupted (`Ctrl + g` toggles between **Locked** and **Normal** modes).

### Global (`Normal` & `Locked`)

| Keybinding                    | Action                                              |
| :---------------------------- | :-------------------------------------------------- |
| `Ctrl + g`                    | Toggle between **Locked** and **Normal** mode       |
| `Alt + /`                     | Open searchable keybinding cheat sheet (`zjforgot`) |
| `Alt + w`                     | Fuzzy jump to tab (`zjroom`)                        |
| `Alt + h / j / k / l`         | Move focus between panes                            |
| `Alt + n`                     | Open new split pane                                 |
| `Alt + f`                     | Toggle floating panes                               |
| `Alt + ]` / `Alt + [`         | Cycle next / previous swap layout                   |
| `Alt + =` / `Alt + -`         | Grow / shrink focused pane                          |
| `Alt + i` / `Alt + o`         | Move current tab left / right                       |
| `Alt + p` / `Alt + Shift + p` | Group / mark pane for synchronized input            |

### Custom Shortcuts (`Normal` Mode)

_(All custom runners below launch in a floating pane with `close_on_exit true` and automatically return Zellij to **Locked** mode.)_

| Key                                | Command       | Action                                                                      |
| :--------------------------------- | :------------ | :-------------------------------------------------------------------------- |
| `d` _(also in `Tab` mode)_         | `zj projects` | Open/switch to a project session (`~/Projects`) with `editor` layout        |
| `Shift + d` _(also in `Tab` mode)_ | `zj refs`     | Open/switch to a reference repo (`~/Refs`) with `editor` layout             |
| `c` _(also in `Tab` mode)_         | `zj config`   | Open/switch to dotfiles (`chezmoi`, `scripts`, `bin`) with `editor` layout  |
| `f` _(also in `Tab` mode)_         | `zjroom`      | Fuzzy tab switcher                                                          |
| `e`                                | `zj run`      | Run project (`cargo`/`jv`) or re-run last cached command in a floating pane |
| `Shift + e`                        | `zj exec`     | Open `fzf` command palette (`zj-exec`) and run command in a floating pane   |
| `g`                                | `lazygit`     | Open `lazygit` in a floating pane                                           |
| `Shift + n`                        | `nmtui`       | Open Wi-Fi / network manager in a floating pane                             |
| `Shift + b`                        | `bluetuith`   | Open Bluetooth manager in a floating pane                                   |

---

## ⚙️ General Behavior

- **Theme & Clipboard**: Dynamically includes the active `chezmoi` `.colorscheme` template and sets `copy_command` to `wl-copy` (Wayland) or `xclip -selection clipboard` (Xorg).
- **Session Persistence**: Detaches on quit (`on_quit "detach"`), serializes pane viewports every `300s`, and mirrors sessions (`mirror_session true`).
- **UI Polish**: `pane_frames false`, `mouse_mode false`, `hide_pointer_while_typing true`, and `opacity 0.3` with `blur true`.
