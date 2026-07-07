-- ========================================================================== --
-- 1. SYSTEM OPTIONS & CONFIGURATION
-- ========================================================================== --

local o = vim.opt               -- Create a short variable 'o' for Neovim options
vim.g.mapleader = ' '           -- Set Spacebar as the main shortcut prefix key

o.expandtab = true              -- Convert tab key strokes into spaces
o.shiftwidth = 2                -- Set tab indentation width to 2 spaces
o.number = true                 -- Show the actual line number on your cursor line
o.relativenumber = true         -- Show relative distances for other lines to jump quickly
o.ignorecase = true             -- Make searches case-insensitive by default
o.smartcase = true              -- Switch to case-sensitive if you type a capital letter
o.clipboard = 'unnamedplus'     -- Share clipboard with system apps (Copy/Paste outside Neovim)
o.scrolloff = 16                -- Keep 16 lines of code visible above/below your cursor
o.undofile = true               -- Keep undo history even after closing and reopening files

-- ========================================================================== --
-- 2. LAZY.NVIM PLUGIN MANAGER BOOTSTRAP
-- ========================================================================== --

-- Check if lazy.nvim is downloaded; if not, clone it automatically from GitHub
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)
require("lazy").setup("plugins")
require("key")

