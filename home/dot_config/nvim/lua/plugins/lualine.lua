---@module "lazy"
---@module "lualine"

---@type LazySpec[]
return {
  {
    "nvim-lualine/lualine.nvim",
    ---@param _ LazyPlugin
    ---@param opts table
    ---@return table
    opts = function(_, opts)
      local section_separators, component_separators =
        vim.g.separators.section, vim.g.separators.component
      return {
        options = vim.tbl_deep_extend("force", opts.options or {}, {
          globalstatus = true,
          component_separators = component_separators,
          section_separators = section_separators,
        }),
        sections = {
          lualine_a = opts.sections.lualine_a,
          lualine_b = opts.sections.lualine_b,
          lualine_c = {
            LazyVim.lualine.root_dir(),
          },
          lualine_x = vim.list_slice(opts.sections.lualine_x, 1, 5),
          lualine_y = opts.sections.lualine_y,
          lualine_z = {
            {
              function()
                local ok, conform = pcall(require, "conform")
                if not ok then
                  return ""
                end
                local formatters = conform.list_formatters_for_buffer()
                return #formatters > 0 and (" 󰉢 " .. table.concat(formatters, ",")) or ""
              end,
            },
            {
              "lsp_status",
              icon = " ",
              symbols = {
                spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" },
                done = "",
                separator = " ",
              },
              ignore_lsp = { "copilot" },
            },
          },
        },
      }
    end,
  },
}
