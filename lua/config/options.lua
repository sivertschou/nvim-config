-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.swapfile = false
vim.g.lazyvim_prettier_needs_config = true

-- Set the terminal tab title to the project folder name (instead of "v"/"nvim")
vim.opt.title = true
vim.api.nvim_create_autocmd({ "VimEnter", "DirChanged" }, {
  callback = function()
    vim.opt.titlestring = vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
  end,
})
