---@module "lazy"
---@module "precognition"

---@type LazySpec[]
return {
  {
    "tris203/precognition.nvim",
    event = "VeryLazy",
    keys = {
      {
        "<leader>up",
        function()
          require("precognition").peek()
        end,
        desc = "Peek Precognition Hints",
      },
      {
        "<leader>uP",
        function()
          require("precognition").toggle()
        end,
        desc = "Toggle Precognition Persistent",
      },
    },
    opts = {
      startVisible = false,
      showBlankVirtLine = false,
      disabled_fts = {
        "Avante",
        "AvanteInput",
        "neo-tree",
        "alpha",
        "aerial",
        "snacks_picker_list",
      },
    },
  },
}
