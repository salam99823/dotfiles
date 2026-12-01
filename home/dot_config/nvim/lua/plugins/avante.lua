---@module 'avante'
---@module "lazy"

---@type LazySpec[]
return {
  {
    "yetone/avante.nvim",
    build = "make",
    event = "VeryLazy",
    version = false,
    dependencies = {
      { "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
      {
        "MeanderingProgrammer/render-markdown.nvim",
        opts = {
          file_types = { "markdown", "Avante" },
        },
        ft = { "markdown", "Avante" },
      },
    },
    opts = function()
      local endpoint = "http://127.0.0.1:8080"
      return {
        provider = "llamacpp",
        mode = "legacy",
        selection = {
          hint_display = "none",
        },
        behaviour = {
          auto_suggestions = true,
          auto_set_keymaps = false,
        },
        providers = {
          llamacpp = {
            __inherited_from = "openai",
            endpoint = endpoint,
            model = "qwen2.5-coder-3b-instruct-q4_k_m",
            api_key_name = "cmd:echo no-key",
            extra_request_body = {
              max_tokens = 4096,
            },
          },
          ["llamacpp-reasoning"] = {
            __inherited_from = "openai",
            endpoint = endpoint,
            model = "deepseek-r1-distill-qwen-1.5b-q8_0",
            api_key_name = "cmd:echo no-key",
            extra_request_body = {
              max_tokens = 4096,
            },
          },
        },
      }
    end,
  },
}
