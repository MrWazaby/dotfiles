-- Toggleterm setup
require("toggleterm").setup{
    direction = "float",
    open_mapping = [[<C-\>]], -- or { [[<c-\>]], [[<c-¥>]] } if you also use a Japanese keyboard.
    shell = vim.o.shell,  -- Change the default shell. Can be a string or a function returning a string
    hide_numbers = true -- hide the number column in toggleterm buffers
}

-- Lualine setup
require('lualine').setup{
    options = {
        section_separators = { left = '', right = ''}
    }
}

-- Autoindent setup 
require("guess-indent").setup{
    auto_cmd = true,
    filetype_exclude = { "netrw", "netrwSettings", "netrwFileTree", "netrwHelp" },
    buftype_exclude = { "terminal", "nofile" },
    indent = {
        default = 4,
        tab = 4,
        python = 4,
        javascript = 2,
        typescript = 2,
        html = 2,
        css = 2,
        json = 2,
        yaml = 2
    }
}

-- Ident Blank Lines
 require("ibl").setup()
 require('mini.indentscope').setup({
   symbol = '▎',
 })

-- tiny-inline-diagnostic
require("tiny-inline-diagnostic").setup({
    preset = "classic",
})
vim.diagnostic.config({ virtual_text = false }) -- Disable Neovim's default virtual text diagnostics

-- Others
require('gitsigns').setup()
require('nvim-autopairs').setup()
require('bufferline').setup{}
require('Comment').setup()
