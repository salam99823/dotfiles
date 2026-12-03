# 💤 Neovim Configuration (`~/.config/nvim`)

Custom [Neovim](https://neovim.io) configuration built on [**LazyVim**](https://lazyvim.org) (v8) and managed with [`chezmoi`](https://chezmoi.io).

> **Standalone Usage:** This setup can be used without `chezmoi` by renaming `lua/config/lazy.lua.tmpl` and `lua/config/options.lua.tmpl` to `.lua` and replacing the `{{ ... }}` placeholders with static strings (colorscheme and separator characters).

---

## 🏗️ Directory Structure

```text
~/.config/nvim/
├── init.lua                # Entrypoint bootstrapping lazy.nvim & LazyVim
├── lazyvim.json            # Enabled LazyVim extras (v8)
├── stylua.toml             # Lua formatter rules
└── lua/
    ├── config/
    │   ├── autocmds.lua    # Rust single-quote auto-pair unmap for lifetimes
    │   ├── keymaps.lua     # Custom mappings (e.g., jk -> <Esc>)
    │   ├── lazy.lua        # Rendered from lazy.lua.tmpl (injects .colorscheme)
    │   └── options.lua     # Rendered from options.lua.tmpl (injects .separators)
    ├── plugins/            # Custom plugin specs & LazyVim overrides
    │   ├── avante.lua      # TabbyAPI (Qwen3-8B-exl3) provider & render-markdown integration
    │   ├── cmp.lua         # blink.cmp with signature help & friendly-snippets
    │   ├── conform.lua     # Per-filetype formatters (ruff, prettierd, stylua, taplo)
    │   ├── dial.lua        # Extended increment/decrement rules (Rust, Python, TOML, conf)
    │   ├── dracula.lua     # Transparent Dracula theme overrides
    │   ├── incline.lua     # Floating top-right winbar with diagnostics & git diff
    │   ├── lspconfig.lua   # System jdtls & rust-analyzer delegation
    │   ├── lualine.lua     # Global statusline with active formatters & LSP status
    │   ├── mason*.lua      # Mason Nerd Font icons & ensured LSP servers
    │   ├── neo-tree.lua    # Auto-close on file open & show hidden files
    │   ├── obsidian.lua    # Markdown workspaces (~/vaults/personal & ~/vaults/work)
    │   ├── tokyonight.lua  # Transparent Tokyo Night theme overrides
    │   ├── treesitter.lua  # Extra parser guarantees (css)
    │   └── wakatime.lua    # Coding activity tracking (vim-wakatime)
    └── utils/
        ├── init.lua        # Plugin inheritance & source helpers
        ├── maper.lua       # Concise keymap wrappers (Nm, Im, Vm, Tm, Um)
        └── types.lua       # LuaLS type annotations
```

---

## 🧩 Enabled LazyVim Extras (`lazyvim.json`)

- **Languages**: C/C++ (`clangd`), Git, Java (`jdtls`), JSON, Markdown, Python, Rust (`rustaceanvim`), SQL, Tailwind CSS, LaTeX (`tex`), TOML, YAML.
- **Coding & Refactoring**: `luasnip`, `mini.comment`, `mini.surround`, `neogen`, `yanky`, `dial.nvim`, `inc-rename`, `refactoring.nvim`.
- **Navigation & UI**: `snacks.picker`, `aerial`, `harpoon2`, `navic`, `alpha`, `smear-cursor`, `treesitter-context`, `mini.hipatterns`.
- **Formatting, Linting & Testing**: `prettier`, `eslint`, `neoconf`, `neotest` (`test.core`).
- **Tools & Integrations**: `chezmoi`, `dot`, `octo.nvim` (GitHub), `rest.nvim`, `vscode`.

---

## ✨ Customizations & Highlights

### 🎨 UI & Statusline

- **Transparent Colorschemes**: Both [`Mofiqul/dracula.nvim`](https://github.com) and [`folke/tokyonight.nvim`](https://github.com) are configured with transparent backgrounds for normal buffers, floats, Neo-tree, and sidebars. Active theme is controlled by `chezmoi` (`.colorscheme`).
- **Floating Winbar ([`b0o/incline.nvim`](https://github.com))**: Displays file icon, modified indicator (`●`), buffer diagnostics, and `gitsigns` diff counts in the top-right corner using Lualine's active theme and `chezmoi` separators (`<leader>uN` to toggle).
- **Enhanced Lualine**: Uses `globalstatus = true` and displays active `conform.nvim` formatters (`  `) alongside live LSP server status (``).
- **Neo-tree**: Automatically closes when a file is opened and displays hidden dotfiles by default.

### 🛠️ Language Tooling & Editing

- **Completion (`saghen/blink.cmp`)**: Enabled with `friendly-snippets` and live function signature help (`signature.enabled = true`).
- **Formatting (`stevearc/conform.nvim`)**:
  - **Python**: `ruff_fix`, `ruff_format`, `ruff_organize_imports`
  - **Web / Markup**: `prettierd` / `prettier` (`js`, `ts`, `json`, `css`, `markdown`, `yaml`), `biome` (`json`), `markdownlint`
  - **Systems / Config**: `rustfmt` (`rust`), `taplo` (`toml`), `stylua` (`lua`)
- **LSP & Mason**: Ensures `cssls`, `lua_ls`, `pylsp`, `biome`, `taplo`, and `hydra_lsp` via Mason, while delegating `rust_analyzer` to `rustaceanvim` and using the system-installed `jdtls` binary for Java.
- **Smart Increment/Decrement (`monaqa/dial.nvim`)**: Custom cycling rules for Rust (`let` ↔ `let mut`, `&` ↔ `&mut`, `fn` ↔ `pub fn`, `struct` ↔ `pub struct`, `&&` ↔ `||`), Python (`and` ↔ `or`, docstrings), SemVer in TOML, and `yes` ↔ `no` in `.conf` files.
- **Obsidian (`obsidian-nvim/obsidian.nvim`)**: Lazy-loaded on Markdown files with `personal` (`~/vaults/personal`) and `work` (`~/vaults/work`) vaults.

---

## ⌨️ Custom Keymaps & Autocmds

- **`jk` (Insert mode)**: Exit Insert mode to Normal mode (`<Esc>`).
- **`<leader>uN` (Normal mode)**: Toggle floating `incline.nvim` winbar.
- **Rust Lifetime Fix (`autocmds.lua`)**: Unmaps single-quote (`'`) auto-pairing from `mini.pairs` in Rust buffers so lifetime annotations (`'a`, `'static`) don't insert stray closing quotes.
- **Zellij Scrollback Optimization (`autocmds.lua`)**: Disables animations, swap/undo files, spellcheck, and Treesitter on temporary `/tmp/zellij-*` scrollback buffers.
- **Avante Thought Auto-Folding (`autocmds.lua`)**: Automatically collapses `## 🤔 Thought content:` reasoning blocks in `Avante` / `markdown.Avante` buffers via a custom `foldexpr` while keeping the main response expanded.
