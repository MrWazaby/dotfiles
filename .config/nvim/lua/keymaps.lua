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
vim.keymap.set('n', '<C-Up>', '<C-w>k', opts)
vim.keymap.set('n', '<C-Down>', '<C-w>j', opts)
vim.keymap.set('n', '<C-Left>', '<C-w>h', opts)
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
-- Help
vim.keymap.set('n', '<leader>', ':WhichKey \'<Space>\'<CR>', opts)
-- Telescope
vim.keymap.set('n', '<leader>ff', ':Telescope find_files<CR>', opts)
vim.keymap.set('n', '<leader>fg', ':Telescope live_grep<CR>', opts)
vim.keymap.set('n', '<leader>fb', ':Telescope buffers<CR>', opts)
-- Windows
vim.keymap.set('n', '<leader>wvv', '<C-w>s', opts)
vim.keymap.set('n', '<leader>wv', '<C-w>v', opts)
-- Git
vim.keymap.set('n', '<leader>gn', ':Gitsigns nav_hunk next<CR>', opts)
vim.keymap.set('n', '<leader>gp', ':Gitsigns nav_hunk prev<CR>', opts)
vim.keymap.set('n', '<leader>gr', ':Gitsigns reset_hunk<CR>', opts)
vim.keymap.set('n', '<leader>gd', ':Gitsigns preview_hunk_inline<CR>', opts)
vim.keymap.set('n', '<leader>gb', ':Gitsigns blame_line<CR>', opts)
-- AI
vim.keymap.set('n', '<leader>ae', ':Copilot enable<CR>', opts)
vim.keymap.set('n', '<leader>ad', ':Copilot disable<CR>', opts)
vim.keymap.set('n', '<leader>ap', ':CodeCompanionActions<CR>', opts)
vim.keymap.set('n', '<leader>ac', ':CodeCompanionChat<CR>', opts)
vim.keymap.set('v', '<leader>ap', ':CodeCompanionActions<CR>', opts)

-- Disable Ctrl+Up and Ctrl+Down in Vimwiki
 vim.api.nvim_create_autocmd("FileType", {
   pattern = "vimwiki",
   callback = function()
     local opts = { buffer = true, nowait = true }
     vim.keymap.del("n", "<C-Up>", opts)
     vim.keymap.del("n", "<C-Down>", opts)
   end,
 })
