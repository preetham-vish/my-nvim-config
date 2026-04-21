-- ADDED: mapleader must be set before lazy.setup to work in keymaps.lua
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- lazy vim plugin - bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)



-- I have added this block to decrease the tab space 	~ pre on 30-01-26

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- for better searching
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- more configs 
vim.opt.mouse = "a"      -- mouse support when you want it
vim.opt.signcolumn = "yes" -- prevent layout shift
vim.opt.wrap = false     -- no surprise line wrapping
vim.opt.termguicolors = true

-- y yanks to the clipboard as well. 
vim.opt.clipboard = "unnamedplus" 

-- line numbers are shown
vim.opt.number = true
vim.opt.relativenumber = true 

-- undo survives after file restart 
vim.opt.undofile = true

-- higlight current line and column 
vim.opt.cursorline = true

--vim.cmd("colorscheme tokyonight")

vim.opt.shortmess = vim.opt.shortmess + "nosITcFWA"  -- Lua-style append
-- Or in Vimscript: set shortmess+=nosITcFWA

-- load plugins from the 'plugins' folder
require("lazy").setup("plugins")


-- disables the next line to be a comment after hitting enter on a comment line

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
  pattern = "*",
  callback = function()
    vim.opt_local.formatoptions:remove({ "c", "r", "o" })
  end,
})

-- load keymaps 
require("keymaps")

-- colorscheme
vim.cmd.colorscheme("catppuccin")
