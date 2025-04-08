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
    ensure_installed = { 'bashls', 'lua_ls', 'terraformls', 'html', 'cssls', 'eslint', 'pylsp', 'ansiblels', 'volar' },
})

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
