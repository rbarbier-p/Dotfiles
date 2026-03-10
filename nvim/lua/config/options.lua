-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Use zsh as a login shell so it sources .zshrc properly
-- This ensures tools like opencode can be found
vim.o.shell = "/bin/zsh"
vim.o.shellcmdflag = "-lc" -- -l = login shell, -c = execute command
