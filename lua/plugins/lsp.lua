return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Ruff：已经修好
        ruff = {
          mason = false,
          cmd = { "ruff", "server" },
        },

        -- Pyright：强制读 uv .venv（核心修复！）
        pyright = {
          enabled = true,
          settings = {
            python = {
              -- 自动读取当前项目的 uv 虚拟环境
              pythonPath = vim.fn.getcwd() .. "/.venv/bin/python",
              venvPath = vim.fn.getcwd(),
              venv = ".venv",
              analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "openFilesOnly",
              },
            },
          },
        },
      },
    },
  },
}
