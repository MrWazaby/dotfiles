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

-- Others
require('gitsigns').setup()
require('nvim-autopairs').setup()
require('bufferline').setup{}
require("ibl").setup()
