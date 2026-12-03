---@module "avante"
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
    opts = function(_, opts)
      opts.selection = {
        hint_display = "none",
      }
      opts.behaviour = {
        auto_suggestions = false,
        auto_set_keymaps = false,
      }
      opts.disabled_tools = {
        "list_files",
        "search_files",
        "read_file_toplevel_symbols",
        "read_file",
        "create_file",
        "rename_file",
        "delete_file",
        "create_dir",
        "rename_dir",
        "delete_dir",
        "grep",
        "ls",
        "glob",
        "git_diff",
        "git_commit",
        "run_python",
        "rag_search",
        "web_search_tavily",
        "fetch",
        "view",
        "insert",
        "undo_edit",
        "read_todos",
        "write_todos",
        "dispatch_agent",
        "attempt_completion",
      }
      opts.system_prompt = [[
You have ONLY three tools: `bash`, `str_replace`, and `create`.
- Chain independent shell commands in `bash` with `&&` (NEVER `|`), e.g. `fd -t f && git log -n 5 --oneline && nl -ba src/multitask_file.rs`.
- When calling `str_replace`, ALWAYS include 3–5 full lines of surrounding context copied verbatim from `nl -ba` / `cat` output so `old_str` matches uniquely.
- Never repeat a failed `str_replace` call with the same `old_str`.
- Keep `<think>` reasoning under 5 short sentences.
]]
      opts.provider = "tabbyapi"
      opts.providers = {
        tabbyapi = {
          __inherited_from = "openai",
          api_key_name = "TABBY_API_KEY",
          endpoint = "http://localhost:5000/v1",
          model = "Qwen3-8B-exl3",
          use_response_api = false,
          timeout = 30000,
          extra_request_body = {
            temperature = 0.2,
            max_tokens = 3072,
            repetition_penalty = 1.08,
            chat_template_kwargs = {
              enable_thinking = true,
            },
          },
        },
      }
    end,
  },
}
