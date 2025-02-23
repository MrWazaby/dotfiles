-- define common options
local opts = {
    noremap = true,      -- non-recursive
    silent = true,       -- do not show message
}

-----------------
-- Normal mode --
-----------------

-- Set leader
vim.g.mapleader = " "

-- Hint: see `:h vim.map.set()`
-- Better window navigation
vim.keymap.set('n', '<C-Up>', '<C-w>h', opts)
vim.keymap.set('n', '<C-Down>', '<C-w>j', opts)
vim.keymap.set('n', '<C-Left>', '<C-w>k', opts)
vim.keymap.set('n', '<C-Right>', '<C-w>l', opts)

-- Resize with arrows
-- delta: 2 lines
vim.keymap.set('n', '<C-r-Up>', ':resize -2<CR>', opts)
vim.keymap.set('n', '<C-r-Down>', ':resize +2<CR>', opts)
vim.keymap.set('n', '<C-r-Left>', ':vertical resize -2<CR>', opts)
vim.keymap.set('n', '<C-r-Right>', ':vertical resize +2<CR>', opts)

-----------------
-- Visual mode --
-----------------

-- Hint: start visual mode with the same area as the previous area and the same mode
vim.keymap.set('v', '<', '<gv', opts)
vim.keymap.set('v', '>', '>gv', opts)

-----------------
-- Leader fnct --
-----------------
vim.keymap.set('n', '<leader>', ':WhichKey \'<Space>\'<CR>', {})
vim.keymap.set('n', '<leader>ff', ':Telescope find_files<CR>', {})
vim.keymap.set('n', '<leader>fg', ':Telescope live_grep<CR>', {})
vim.keymap.set('n', '<leader>fb', ':Telescope buffers<CR>', {})
vim.keymap.set('n', '<leader>wh', '<C-w>s', opts)
vim.keymap.set('n', '<leader>wv', '<C-w>v', opts)

