require("options")

-- Install package manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
  -- use the version from the lockfile, otherwise lazy.nvim would overwrite it
  local lock = vim.fn.readfile(vim.fn.stdpath("config") .. "/lazy-lock.json")
  local commit = vim.json.decode(table.concat(lock, "\n"))["lazy.nvim"].commit
  vim.fn.system({ "git", "-C", lazypath, "checkout", "--quiet", commit })
end
vim.opt.rtp:prepend(lazypath)
vim.keymap.set("n", "<leader>l", "<cmd>:Lazy<cr>", { desc = "[l]azy (plugin manager)", noremap = true, silent = true })

require("lazy").setup({
  -- misc
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
  { "christoomey/vim-tmux-navigator" },

  -- editor
  { "folke/which-key.nvim" },
  -- the main branch is an incompatible rewrite, which needs nvim 0.12+
  { "nvim-treesitter/nvim-treesitter", branch = "master", build = ":TSUpdate" },
  { "nvim-treesitter/nvim-treesitter-textobjects", branch = "master" },
  { "echasnovski/mini.nvim" },
  { "gpanders/nvim-parinfer" },

  -- lsp
  { "williamboman/mason.nvim" },
  { "stevearc/conform.nvim" },
  { "neovim/nvim-lspconfig" },
}, {})

vim.cmd.colorscheme("catppuccin-frappe")
require("editor")
require("lsp")
require("repl")
