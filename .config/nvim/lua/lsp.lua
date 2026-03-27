require('mason').setup({
    ui = {
        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
        },
        border = "rounded"
    }
})

require('mason-lspconfig').setup({
    -- A list of servers to automatically install if they're not already installed
    ensure_installed = { 'bashls', 'lua_ls', 'terraformls', 'html', 'cssls', 'eslint', 'pylsp', 'ansiblels', "vtsls", "vue_ls", "gopls", "yamlls"},
})

require('nvim-treesitter').setup {
  -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
  install_dir = vim.fn.stdpath('data') .. '/site'
}

require('nvim-treesitter').install { "bash", "lua", "json", "yaml", "html", "css", "javascript", "typescript", "python", "vue", "terraform", "go", "jinja"}

-- Generic configuration for LSP servers
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Define LSP configurations
vim.lsp.config.bashls = {
  cmd = { 'bash-language-server', 'start' },
  filetypes = { 'sh' },
  root_markers = { '. git' },
  capabilities = capabilities,
}

vim.lsp.config. lua_ls = {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { '. git', '. luarc.json', '.luacheckrc' },
  capabilities = capabilities,
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      diagnostics = { globals = { 'vim' } },
      workspace = { library = vim.api.nvim_get_runtime_file('', true) },
      telemetry = { enable = false },
    },
  },
}

vim.lsp.config. terraformls = {
  cmd = { 'terraform-ls', 'serve' },
  filetypes = { 'terraform', 'tf' },
  root_markers = { '. terraform', '. git' },
  capabilities = capabilities,
}

vim.lsp.config.html = {
  cmd = { 'vscode-html-language-server', '--stdio' },
  filetypes = { 'html' },
  root_markers = { '.git', 'package.json' },
  capabilities = capabilities,
}

vim.lsp.config.cssls = {
  cmd = { 'vscode-css-language-server', '--stdio' },
  filetypes = { 'css', 'scss', 'less' },
  root_markers = { '.git', 'package. json' },
  capabilities = capabilities,
}

vim.lsp.config.eslint = {
  cmd = { 'vscode-eslint-language-server', '--stdio' },
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'vue' },
  root_markers = { '.eslintrc', '. eslintrc.js', '.eslintrc.json', 'package.json' },
  capabilities = capabilities,
}

vim.lsp.config.pylsp = {
  cmd = { 'pylsp' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.py', 'setup.cfg', 'requirements.txt', '. git' },
  capabilities = capabilities,
}

vim.lsp.config.yamlls = {
  cmd = { "yaml-language-server", "--stdio" },
  filetypes = { "yaml", "yaml.docker-compose" },
  root_markers = { ".git" },
  capabilities = capabilities,
  settings = {
    yaml = {
      validate = true,
      format = { enable = true },
      schemaStore = { enable = true },
      -- keep it attached to all YAML; we'll use ansiblels only where you manually attach it
    },
  },
}

-- Jinja & Ansible
vim.filetype.add({
  extension = {
    jinja  = "jinja",
    jinja2 = "jinja",
    j2     = "jinja",
  },
})

vim.lsp.config.ansiblels = {
  cmd = { "ansible-language-server", "--stdio" },
  filetypes = { "ansible_yaml" }, -- use a dummy type to prevent global YAML attachment
  root_markers = { "ansible.cfg", ".ansible-lint", ".git" },
  capabilities = capabilities,
}

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = {
    "*/playbooks/*.yml",
    "*/playbooks/*.yaml",
    "*/tasks/*.yml",
    "*/tasks/*.yaml",
    "*/roles/*/handlers/*.yml",
    "*/roles/*/handlers/*.yaml",
  },
  callback = function()
    vim.bo.filetype = "yaml"
    vim.b.ansible = true
    -- manually attach ansiblels for these files
    local lspconfig = require('lspconfig')
    lspconfig.ansiblels.manager.try_add()
  end,
})

-- Go configuration
vim.lsp.config.gopls = {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gowork", "gotmpl" },
  root_markers = { "go.work", "go.mod", ".git" },
  capabilities = capabilities,
  settings = {
    gopls = {
      gofumpt = true,
      usePlaceholders = true,
      completeUnimported = true,

      analyses = {
        unusedparams = true,
        nilness = true,
        unusedwrite = true,
        shadow = true,
      },

      staticcheck = true,

      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
    },
  },
}

-- VueJS configuration
local vue_language_server_path = vim.fn.expand '$MASON/packages' .. '/vue-language-server' .. '/node_modules/@vue/language-server'
local tsserver_filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' }
local vue_plugin = {
  name = '@vue/typescript-plugin',
  location = vue_language_server_path,
  languages = { 'vue' },
  configNamespace = 'typescript',
}
local vtsls_config = {
  settings = {
    vtsls = {
      tsserver = {
        globalPlugins = {
          vue_plugin,
        },
      },
    },
  },
  filetypes = tsserver_filetypes,
}

local ts_ls_config = {
  init_options = {
    plugins = {
      vue_plugin,
    },
  },
  filetypes = tsserver_filetypes,
}

local vue_ls_config = {}
vim.lsp.config('vtsls', vtsls_config)
vim.lsp.config('vue_ls', vue_ls_config)
vim.lsp.enable({'vtsls', 'vue_ls'})

-- Vue LSP
local lspconfig = require('lspconfig')
vim.lsp.config.vtsls = vim.tbl_extend('force', vtsls_config, {
  cmd = { 'vtsls', '--stdio' },
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'vue' },
  root_markers = { 'package.json', 'tsconfig.json', 'jsconfig.json', '.git' },
})

vim.lsp.enable('vtsls')

