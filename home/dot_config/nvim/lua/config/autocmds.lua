-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here
local function augroup(name)
  return vim.api.nvim_create_augroup("user_" .. name, { clear = true })
end

vim.api.nvim_create_autocmd("FileType", {
  group = augroup("rust_pairs"),
  pattern = "rust",
  callback = function(_)
    require("mini.pairs").unmap("i", "'", "''")
  end,
})

vim.api.nvim_create_autocmd("BufReadPre", {
  group = augroup("zellij_scrollback"),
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

_G.avante_thought_foldexpr = function(lnum)
  local line = vim.fn.getline(lnum)

  if line:match("^##%s*.*Thought content:") then
    return ">1"
  end

  if line:match("^>") then
    for i = lnum - 1, 1, -1 do
      local prev = vim.fn.getline(i)
      if prev:match("^##%s*.*Thought content:") then
        return "1"
      end
      if prev ~= "" and not prev:match("^>") then
        return "0"
      end
    end
  end

  if line == "" and lnum > 1 and vim.fn.getline(lnum - 1):match("^##%s*.*Thought content:") then
    return "1"
  end

  return "0"
end

local function is_avante_buf(buf)
  if not vim.api.nvim_buf_is_valid(buf) then
    return false
  end
  local ft = vim.bo[buf].filetype
  return ft == "markdown.Avante" or ft == "Avante"
end

local function enforce_avante_folds(buf)
  if not is_avante_buf(buf) then
    return
  end
  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    vim.wo[win].foldenable = true
    vim.wo[win].foldmethod = "expr"
    vim.wo[win].foldexpr = "v:lua.avante_thought_foldexpr(v:lnum)"
    vim.wo[win].foldlevel = 0
  end
  vim.api.nvim_buf_call(buf, function()
    vim.cmd("silent! normal! zx")
  end)

  if not vim.b[buf].avante_fold_attached then
    vim.b[buf].avante_fold_attached = true
    vim.api.nvim_buf_attach(buf, false, {
      on_lines = function(_, b)
        vim.schedule(function()
          enforce_avante_folds(b)
        end)
      end,
    })
  end
end

vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter", "WinEnter", "BufEnter" }, {
  group = augroup("avante_thought_folding"),
  callback = function(ev)
    if is_avante_buf(ev.buf) then
      vim.defer_fn(function()
        enforce_avante_folds(ev.buf)
      end, 50)
    end
  end,
})
