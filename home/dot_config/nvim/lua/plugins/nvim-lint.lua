return {
  "mfussenegger/nvim-lint",
  opts = {
    linters = {
      markdownlint = {
        condition = function(ctx)
          local buf = vim.fn.bufnr(ctx.filename)
          if buf == -1 then
            return vim.bo.filetype ~= "Avante" and vim.bo.buftype == ""
          end
          return vim.bo[buf].filetype ~= "Avante" and vim.bo[buf].buftype == ""
        end,
      },
      ["markdownlint-cli2"] = {
        condition = function(ctx)
          local buf = vim.fn.bufnr(ctx.filename)
          if buf == -1 then
            return vim.bo.filetype ~= "Avante" and vim.bo.buftype == ""
          end
          return vim.bo[buf].filetype ~= "Avante" and vim.bo[buf].buftype == ""
        end,
      },
    },
  },
}
