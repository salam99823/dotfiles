---@module "lazy"
---@module "lensline"

---@type LazySpec[]
return {
  {
    "oribarilan/lensline.nvim",
    event = "LspAttach",
    keys = {
      {
        "<leader>cL",
        function()
          local lensline = require("lensline")
          local profile = vim.g.lensline_profile or "basic"
          local next_profile = "basic"
          if profile == "basic" then
            next_profile = "info"
          elseif profile == "info" then
            next_profile = "off"
          end
          vim.g.lensline_profile = next_profile
          lensline.switch_profile(next_profile)
          vim.notify("Lensline profile: " .. next_profile, vim.log.levels.INFO)
        end,
        desc = "Cycle Lensline Profile (basic/info/off)",
      },
    },
    opts = {
      profiles = {
        {
          name = "basic",
          providers = {
            {
              name = "usages",
              show_zero = false,
            },
            {
              name = "last_author",
              enabled = true,
            },
          },
        },
        {
          name = "info",
          providers = {
            {
              name = "usages",
              enabled = true,
              include = { "refs", "defs", "impls" },
              breakdown = true,
              show_zero = false,
            },
            {
              name = "complexity",
              enabled = true,
            },
            {
              name = "function_length",
              enabled = true,
              event = { "BufWritePost", "TextChanged" },
              ---Display function line count for functions with 15+ lines
              ---@param bufnr integer
              ---@param func_info { line: integer, end_line?: integer, name?: string }
              ---@param _ table
              ---@param callback fun(item: { line: integer, text: string }?)
              handler = function(bufnr, func_info, _, callback)
                local utils = require("lensline.utils")
                local function_lines = utils.get_function_lines(bufnr, func_info)
                local func_line_count = math.max(0, #function_lines - 1) -- Subtract 1 for signature
                if func_line_count < 15 then
                  callback(nil)
                  return
                end

                local total_lines = vim.api.nvim_buf_line_count(bufnr)
                callback({
                  line = func_info.line,
                  text = string.format("(%d/%d lines)", func_line_count, total_lines),
                })
              end,
            },
          },
        },
        {
          name = "off",
          providers = {},
        },
      },
    },
  },
}
