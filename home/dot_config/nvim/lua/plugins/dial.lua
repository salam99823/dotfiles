---@module "lazy"
---@module "dial"

---@type LazySpec[]
return {
  "monaqa/dial.nvim",
  opts = function(_, opts)
    local augend = require("dial.augend")

    local cpp_augends = {
      augend.constant.alias.bool,
      augend.integer.alias.decimal,
      augend.integer.alias.hex,
      augend.integer.alias.binary,
      augend.constant.new({ elements = { "&&", "||" }, word = false, cyclic = true }),
      augend.constant.new({ elements = { "==", "!=" }, word = false, cyclic = true }),
      augend.constant.new({
        elements = { "public", "private", "protected" },
        word = true,
        cyclic = true,
      }),
      augend.constant.new({ elements = { "const", "constexpr" }, word = true, cyclic = true }),
      augend.constant.new({ elements = { "nullptr", "NULL" }, word = true, cyclic = true }),
    }

    return vim.tbl_deep_extend("force", opts, {
      dials_by_ft = {
        rust = "rust",
        toml = "toml",
        conf = "conf",
        jsonc = "json",
        markdown = "markdown",
        c = "cpp",
        cpp = "cpp",
        java = "java",
        sql = "sql",
        mysql = "sql",
        plsql = "sql",
        css = "tailwind",
        html = "tailwind",
        javascriptreact = "tailwind",
        typescriptreact = "tailwind",
        vue = "tailwind",
      },
      groups = {
        default = vim.list_extend(opts.groups.default or {}, {
          augend.date.alias["%Y-%m-%d"],
          augend.case.new({
            types = {
              "camelCase",
              "snake_case",
              "PascalCase",
              "SCREAMING_SNAKE_CASE",
              "kebab-case",
            },
            cyclic = true,
          }),
        }),
        markdown = vim.list_extend(opts.groups.markdown or {}, {
          augend.constant.new({
            elements = { "[ ]", "[x]", "[-]" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "[!NOTE]", "[!TIP]", "[!IMPORTANT]", "[!WARNING]", "[!CAUTION]" },
            word = false,
            cyclic = true,
          }),
          augend.misc.alias.markdown_header,
        }),
        json = vim.list_extend(opts.groups.json or {}, {
          augend.constant.alias.bool,
        }),
        lua = vim.list_extend(opts.groups.lua or {}, {
          augend.paren.alias.lua_str_literal,
          augend.paren.alias.quote,
          augend.constant.new({ elements = { "and", "or" }, word = true, cyclic = true }),
          augend.constant.new({ elements = { "==", "~=" }, word = false, cyclic = true }),
          augend.constant.new({ elements = { "pairs", "ipairs" }, word = true, cyclic = true }),
        }),
        python = vim.list_extend(opts.groups.python or {}, {
          augend.constant.new({
            elements = { "and", "or" },
            word = true,
            cyclic = true,
          }),
          augend.paren.new({
            patterns = {
              { "'''", "'''" },
              { '"""', '"""' },
            },
            nested = false,
            escape_char = [[\]],
            cyclic = true,
          }),
          augend.paren.alias.quote,
          augend.integer.alias.octal,
          augend.integer.alias.binary,
        }),
        cpp = cpp_augends,
        rust = {
          augend.constant.new({
            elements = { "let mut", "let" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "&mut", "&" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "pub use", "use" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "pub mod", "mod" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "pub struct", "struct" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "pub enum", "enum" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "pub fn", "fn" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "pub const", "const" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "&&", "||" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { ".unwrap()", '.expect("")', "?" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { ".iter()", ".iter_mut()", ".into_iter()" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { ".clone()", ".to_owned()", ".into()" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "assert_eq!", "assert_ne!" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "==", "!=" },
            word = false,
            cyclic = true,
          }),

          -- Result wrapper toggle: Ok(...) <-> Err(...) preserving inner text
          augend.user.new({
            find = function(line, _)
              local s, e = line:find("Ok%b()")
              if not s then
                s, e = line:find("Err%b()")
              end
              if s then
                return { from = s, to = e }
              end
            end,
            add = function(text, _, _)
              if text:sub(1, 2) == "Ok" then
                text = "Err" .. text:sub(3)
              else
                text = "Ok" .. text:sub(4)
              end
              return { text = text, cursor = #text }
            end,
          }),

          -- Option wrapper toggle: Some(...) <-> None
          augend.user.new({
            find = function(line, _)
              local s, e = line:find("Some%b()")
              if not s then
                s, e = line:find("%f[%w]None%f[%W]")
              end
              if s then
                return { from = s, to = e }
              end
            end,
            add = function(text, _, _)
              if text == "None" then
                text = "Some()"
                return { text = text, cursor = 5 } -- places cursor inside ()
              else
                text = "None"
                return { text = text, cursor = 4 }
              end
            end,
          }),

          augend.constant.alias.bool,
          augend.integer.alias.decimal,
          augend.integer.alias.hex,
          augend.integer.alias.octal,
          augend.integer.alias.binary,
          augend.paren.alias.rust_str_literal,
        },
        toml = {
          augend.constant.alias.bool,
          augend.integer.alias.decimal,
          augend.semver.alias.semver,
        },
        conf = {
          augend.constant.alias.bool,
          augend.integer.alias.decimal,
          augend.semver.alias.semver,
          augend.constant.new({
            elements = { "yes", "no" },
            word = true,
            cyclic = true,
          }),
        },
        java = {
          augend.constant.alias.bool,
          augend.integer.alias.decimal,
          augend.integer.alias.hex,
          augend.integer.alias.binary,
          augend.paren.alias.quote,
          augend.constant.new({
            elements = { "public", "private", "protected" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "&&", "||" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "==", "!=" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "int", "long", "double" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "List", "Set", "Map" },
            word = true,
            cyclic = true,
          }),
        },

        sql = {
          augend.constant.alias.bool,
          augend.integer.alias.decimal,
          augend.constant.new({
            elements = { "ASC", "DESC" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "AND", "OR" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "IS NULL", "IS NOT NULL" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "IN", "NOT IN" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "INNER JOIN", "LEFT JOIN", "RIGHT JOIN", "FULL JOIN" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "UNION", "UNION ALL" },
            word = false,
            cyclic = true,
          }),
        },

        tailwind = {
          augend.constant.alias.bool,
          augend.integer.alias.decimal,
          augend.hexcolor.new({ case = "lower" }),
          augend.constant.new({
            elements = { "flex-row", "flex-col", "flex-row-reverse", "flex-col-reverse" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = {
              "justify-start",
              "justify-center",
              "justify-end",
              "justify-between",
              "justify-around",
            },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "items-start", "items-center", "items-end", "items-stretch" },
            word = false,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "block", "inline-block", "flex", "grid", "hidden" },
            word = true,
            cyclic = true,
          }),
          augend.constant.new({
            elements = { "xs", "sm", "md", "lg", "xl", "2xl" },
            word = true,
            cyclic = true,
          }),
        },
      },
    })
  end,
}
