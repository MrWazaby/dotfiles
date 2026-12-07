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
vim.keymap.set('n', '<leader>wb', '<C-w>s', opts)
vim.keymap.set('n', '<leader>wv', '<C-w>v', opts)
-- Git
vim.keymap.set('n', '<leader>gn', ':Gitsigns nav_hunk next<CR>', opts)
vim.keymap.set('n', '<leader>gp', ':Gitsigns nav_hunk prev<CR>', opts)
vim.keymap.set('n', '<leader>gr', ':Gitsigns reset_hunk<CR>', opts)
vim.keymap.set('n', '<leader>gd', ':Gitsigns preview_hunk_inline<CR>', opts)
vim.keymap.set('n', '<leader>gb', ':Gitsigns blame_line<CR>', opts)
-- AI
vim.keymap.set('n', '<leader>ap', ':CodeCompanionActions<CR>', opts)
vim.keymap.set('n', '<leader>ac', ':CodeCompanionChat<CR>', opts)
vim.keymap.set('v', '<leader>ap', ':CodeCompanionActions<CR>', opts)
-- File Operations
vim.keymap.set('n', '<leader>Fs', ':w<CR>', opts)
vim.keymap.set('n', '<leader>Fq', ':q<CR>', opts)
vim.keymap.set('n', '<leader>Fw', ':wq<CR>', opts)
vim.keymap.set('n', '<leader>FN', ':enew<CR>', opts)
-- Buffer Management
vim.keymap.set('n', '<leader>bd', ':bdelete<CR>', opts)
vim.keymap.set('n', '<leader>bn', ':bnext<CR>', opts)
vim.keymap.set('n', '<leader>bp', ':bprevious<CR>', opts)
vim.keymap.set('n', '<leader>bD', ':bufdo bdelete<CR>', opts)
-- LSP / Code Navigation
vim.keymap.set('n', '<leader>ld', ':lua vim.lsp.buf.definition()<CR>', opts)
vim.keymap.set('n', '<leader>lr', ':lua vim.lsp.buf.references()<CR>', opts)
vim.keymap.set('n', '<leader>li', ':lua vim.lsp.buf.implementation()<CR>', opts)
vim.keymap.set('n', '<leader>lh', ':lua vim.lsp.buf.hover()<CR>', opts)
vim.keymap.set('n', '<leader>la', ':lua vim.lsp.buf.code_action()<CR>', opts)
vim.keymap.set('n', '<leader>lf', ':lua vim.lsp.buf.format()<CR>', opts)
-- Diagnostics
vim.keymap.set('n', '<leader>dd', ':lua vim.diagnostic.open_float()<CR>', opts)
vim.keymap.set('n', '<leader>dn', ':lua vim.diagnostic.goto_next()<CR>', opts)
vim.keymap.set('n', '<leader>dp', ':lua vim.diagnostic.goto_prev()<CR>', opts)
-- UI / Quality of Life
vim.keymap.set('n', '<leader>th', ':set hlsearch!<CR>', opts)
vim.keymap.set('n', '<leader>tl', ':set number!<CR>', opts)
vim.keymap.set('n', '<leader>tr', ':set relativenumber!<CR>', opts)
vim.keymap.set('n', '<leader>tw', ':set wrap!<CR>', opts)
-- Search & Replace
vim.keymap.set('n', '<leader>sr', ':%s/\\//gI<Left><Left><Left>', opts)
vim.keymap.set('n', '<leader>sc', ':%nohlsearch<CR>', opts)
-- Move lines
vim.keymap.set('n', '<leader>m<Down>', ':m .+1<CR>==', opts)
vim.keymap.set('n', '<leader>m<Up>', ':m .-2<CR>==', opts)
vim.keymap.set('v', '<leader>m<Down>', ":m '>+1<CR>gv=gv", opts)
vim.keymap.set('v', '<leader>m<Up>', ":m '<-2<CR>gv=gv", opts)

-- Disable Ctrl+Up and Ctrl+Down in Vimwiki
 vim.api.nvim_create_autocmd("FileType", {
   pattern = "vimwiki",
   callback = function()
     local opts = { buffer = true, nowait = true }
     vim.keymap.del("n", "<C-Up>", opts)
     vim.keymap.del("n", "<C-Down>", opts)
   end,
 })
