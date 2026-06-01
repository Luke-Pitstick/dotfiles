-- Load NVChad defaults
local on_attach = require("nvchad.configs.lspconfig").on_attach
local capabilities = require("nvchad.configs.lspconfig").capabilities

-- ---------------------------------------------------------
-- Helper: Pyright Dynamic Python Path
-- ---------------------------------------------------------
local function set_python_path(command)
  local path = command.args
  local clients = vim.lsp.get_clients { bufnr = vim.api.nvim_get_current_buf(), name = 'pyright' }
  for _, client in ipairs(clients) do
    if client.settings then
      client.settings.python = vim.tbl_deep_extend('force', client.settings.python --[[@as table]], { pythonPath = path })
    else
      client.config.settings = vim.tbl_deep_extend('force', client.config.settings, { python = { pythonPath = path } })
    end
    client:notify('workspace/didChangeConfiguration', { settings = nil })
  end
end

-- --------------------------
-- 1. Default Servers
-- --------------------------
local default_servers = {
  "bashls", "clangd", "cssls", "dockerls", "html", 
  "marksman", "taplo", "terraformls", "tflint", "ts_ls", "vimls",
}

for _, lsp in ipairs(default_servers) do
  vim.lsp.config(lsp, { on_attach = on_attach, capabilities = capabilities })
end

-- --------------------------
-- 2. Python Setup (The Fix)
-- --------------------------

-- A. PYRIGHT: Handles Autocomplete, Definitions, and Imports
-- We MUST include this to stop the "import-error" messages by turning off strict checking.
vim.lsp.config("pyright", {
  capabilities = capabilities,
  cmd = { 'pyright-langserver', '--stdio' },
  root_markers = { '.git', 'pyproject.toml', 'setup.py', 'requirements.txt' },
  
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        typeCheckingMode = "off",
      },
    },
  },

  on_attach = function(client, bufnr)
    on_attach(client, bufnr)
    vim.api.nvim_buf_create_user_command(bufnr, 'LspPyrightSetPythonPath', set_python_path, {
      desc = 'Reconfigure pyright path', nargs = 1, complete = 'file',
    })
  end,
})

-- B. RUFF: Handles Linting & Formatting
-- (I added your specific init_options here)
vim.lsp.config("ruff", {
  on_attach = function(client, bufnr)
    -- Disable Hover from Ruff so it doesn't clash with Pyright
    client.server_capabilities.hoverProvider = false
    on_attach(client, bufnr)
  end,
  capabilities = capabilities,
  init_options = {
    settings = {
      configuration = {
        lint = {
          unfixable = {"F401"},
          ["extend-select"] = {"TID251"},
          ["flake8-tidy-imports"] = {
            ["banned-api"] = {
              ["typing.TypedDict"] = { msg = "Use `typing_extensions.TypedDict` instead" }
            }
          }
        },
        format = {
          ["quote-style"] = "single"
        }
      }
    }
  }
})

-- --------------------------
-- 3. Go & YAML
-- --------------------------
vim.lsp.config("gopls", {
  on_attach = on_attach, capabilities = capabilities,
  settings = { gopls = { completeUnimported = true, usePlaceholders = true, analyses = { unusedparams = true } } },
})

vim.lsp.config("yamlls", {
  on_attach = on_attach, capabilities = capabilities,
  settings = { yaml = { schemas = {
    ["https://panther-community-us-east-1.s3.amazonaws.com/latest/logschema/schema.json"] = "internal/log_analysis/yamlschemas/schemas/**/*.yml",
  } } },
})

-- --------------------------
-- 4. Enable All Servers
-- --------------------------
vim.lsp.enable(default_servers)
vim.lsp.enable("gopls")
vim.lsp.enable("yamlls")

-- Enable BOTH Python tools
vim.lsp.enable("pyright") 
vim.lsp.enable("ruff")