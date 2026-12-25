---@module "lazy"
---@module "jdtls"

---@type LazySpec[]
return {
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
    opts = function(_, opts)
      opts.cmd = { vim.fn.exepath("jdtls") }
      opts.root_dir = function(path)
        if vim.bo.filetype ~= "java" then
          return nil
        end
        return vim.fs.root(path, vim.lsp.config.jdtls.root_markers) or vim.fs.dirname(path)
      end
      return opts
    end,
  },
}
