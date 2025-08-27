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
    ensure_installed = { 'bashls', 'lua_ls', 'terraformls', 'html', 'cssls', 'eslint', 'pylsp', 'ansiblels', "vtsls", "vue_ls" },
})

require('nvim-treesitter.configs').setup {
    ensure_installed = { "bash", "lua", "json", "yaml", "html", "css", "javascript", "typescript", "python", "vue", "terraform"},
    highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
    },
}

-- Generic configuration for LSP servers
local capabilities = require('cmp_nvim_lsp').default_capabilities()
-- Replace <YOUR_LSP_SERVER> with each lsp server you've enabled.
require('lspconfig')['bashls'].setup {
capabilities = capabilities
}
require('lspconfig')['lua_ls'].setup {
capabilities = capabilities
}
require('lspconfig')['terraformls'].setup {
capabilities = capabilities
}
require('lspconfig')['html'].setup {
capabilities = capabilities
}
require('lspconfig')['cssls'].setup {
capabilities = capabilities
}
require('lspconfig')['eslint'].setup {
capabilities = capabilities
}
require('lspconfig')['pylsp'].setup {
capabilities = capabilities
}
require('lspconfig')['ansiblels'].setup {
capabilities = capabilities
}

-- Ansible detection
vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*/playbooks/*.yml",
  command = "setlocal ft=yaml.ansible"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*/playbooks/*.yaml",
  command = "setlocal ft=yaml.ansible"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*/tasks/*.yml",
  command = "setlocal ft=yaml.ansible"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*/tasks/*.yaml",
  command = "setlocal ft=yaml.ansible"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*/roles/*/handlers/*.yml",
  command = "setlocal ft=yaml.ansible"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*/roles/*/handlers/*.yaml",
  command = "setlocal ft=yaml.ansible"
})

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

local lspconfig = require('lspconfig')
lspconfig.vtsls.setup(vtsls_config)
