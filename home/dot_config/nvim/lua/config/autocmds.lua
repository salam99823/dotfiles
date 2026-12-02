-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here
vim.api.nvim_create_autocmd("FileType", {
  pattern = "rust",
  callback = function(_)
    require("mini.pairs").unmap("i", "'", "''")
  end,
})
vim.api.nvim_create_autocmd("BufReadPre", {
  pattern = { "/tmp/zellij-*", "/tmp/.tmp*" },
  callback = function(ev)
    vim.b[ev.buf].snacks_animate = false
    vim.opt_local.swapfile = false
    vim.opt_local.undofile = false
    vim.opt_local.foldmethod = "manual"
    vim.opt_local.spell = false
    vim.schedule(function()
      pcall(vim.treesitter.stop, ev.buf)
    end)
  end,
})
