---@module "lazy"
---@module "luasnip"

---@type LazySpec[]
return {
  {
    "L3MON4D3/LuaSnip",
    opts = function(_, opts)
      local ls = require("luasnip")
      local postfix = require("luasnip.extras.postfix").postfix
      local fmt = require("luasnip.extras.fmt").fmt
      local i = ls.insert_node
      local f = ls.function_node

      -- Return a fresh function node for each snippet
      local function match_expr()
        return f(function(_, parent)
          return parent.snippet.env.POSTFIX_MATCH
        end)
      end

      local rust_pattern = "[%w%.%_%:%(%)]+$"
      local python_pattern = "[%w%.%_%[%]%\"%'%(%)]+$"

      -- Rust postfix snippets
      ls.add_snippets("rust", {
        postfix({
          trig = ".some",
          match_pattern = rust_pattern,
          dscr = "Wrap expression in Some(...)",
        }, fmt("Some({})", { match_expr() })),

        postfix({
          trig = ".ok",
          match_pattern = rust_pattern,
          dscr = "Wrap expression in Ok(...)",
        }, fmt("Ok({})", { match_expr() })),

        postfix({
          trig = ".err",
          match_pattern = rust_pattern,
          dscr = "Wrap expression in Err(...)",
        }, fmt("Err({})", { match_expr() })),

        postfix({
          trig = ".arc",
          match_pattern = rust_pattern,
          dscr = "Wrap expression in Arc::new(...)",
        }, fmt("Arc::new({})", { match_expr() })),

        postfix({
          trig = ".box",
          match_pattern = rust_pattern,
          dscr = "Wrap expression in Box::new(...)",
        }, fmt("Box::new({})", { match_expr() })),

        postfix({
          trig = ".rc",
          match_pattern = rust_pattern,
          dscr = "Wrap expression in Rc::new(...)",
        }, fmt("Rc::new({})", { match_expr() })),

        postfix({
          trig = ".mutex",
          match_pattern = rust_pattern,
          dscr = "Wrap expression in Mutex::new(...)",
        }, fmt("Mutex::new({})", { match_expr() })),

        postfix({
          trig = ".format",
          match_pattern = rust_pattern,
          dscr = "Format expression with format!(...)",
        }, fmt('format!("{{{}}}", {})', { i(1, ":?"), match_expr() })),
      })

      -- Python postfix snippets
      ls.add_snippets("python", {
        postfix({
          trig = ".len",
          match_pattern = python_pattern,
          dscr = "Wrap expression in len(...)",
        }, fmt("len({})", { match_expr() })),

        postfix({
          trig = ".print",
          match_pattern = python_pattern,
          dscr = "Wrap expression in print(...)",
        }, fmt("print({})", { match_expr() })),

        postfix({
          trig = ".list",
          match_pattern = python_pattern,
          dscr = "Wrap expression in list(...)",
        }, fmt("list({})", { match_expr() })),

        postfix({
          trig = ".str",
          match_pattern = python_pattern,
          dscr = "Wrap expression in str(...)",
        }, fmt("str({})", { match_expr() })),

        postfix({
          trig = ".await",
          match_pattern = python_pattern,
          dscr = "Prepend await to expression",
        }, fmt("await {}", { match_expr() })),
      })

      return opts
    end,
  },
}
