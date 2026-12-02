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
      return {
        selection = {
          hint_display = "none",
        },
        behaviour = {
          auto_suggestions = false,
          auto_set_keymaps = false,
        },
        provider = "tabbyapi",
        providers = {
          tabbyapi = {
            __inherited_from = "openai",
            api_key_name = "TABBY_API_KEY",
            endpoint = "http://localhost:5000/v1",
            model = "Qwen3-8B-exl3",
            use_response_api = false,
            timeout = 30000,
            extra_request_body = {
              temperature = 0.2,
              max_tokens = 4096,
            },
          },
        },
      }
    end,
  },
}
