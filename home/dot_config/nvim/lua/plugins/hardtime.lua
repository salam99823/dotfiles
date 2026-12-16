---@module "lazy"
---@module "hardtime"

---@type LazySpec[]
return {
  {
    "m4xshen/hardtime.nvim",
    lazy = false,
    dependencies = { "MunifTanjim/nui.nvim" },
    keys = {
      { "<leader>uh", "<cmd>Hardtime toggle<cr>", desc = "Toggle Hardtime" },
    },
    opts = {
      -- Slightly higher threshold (default is 2) so minor adjustments aren't blocked
      max_count = 3,
      -- Disable mouse in normal/visual mode to force keyboard habits (optional)
      disable_mouse = false,
      -- Exclude UI & AI buffers where j/k list scrolling is expected
      disabled_filetypes = {
        lazy = false,
        ["dapui*"] = false,
        Avante = true,
        AvanteInput = true,
        AvanteSelectedFiles = true,
        ["neo-tree"] = true,
        snacks_picker_list = true,
        snacks_picker_input = true,
        aerial = true,
        harpoon = true,
        alpha = true,
        qf = true,
        help = true,
      },
    },
  },
}
