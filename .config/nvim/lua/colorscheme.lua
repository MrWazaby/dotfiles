-- define the colorscheme here
local colorscheme = 'onenord'
local airlinetheme = 'deus'

local is_ok, _ = pcall(vim.cmd, "colorscheme " .. colorscheme)
if not is_ok then
    vim.notify('colorscheme ' .. colorscheme .. ' not found!')
    return
end

vim.g["airline_theme"] = airlinetheme
