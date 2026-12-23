require("options")

-- Plugins, managed by the built-in vim.pack. Exact versions are recorded in
-- nvim-pack-lock.json. Use :packupdate to review and apply updates.
vim.api.nvim_create_autocmd("PackChanged", {
  desc = "Keep treesitter parsers in step with the plugin",
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      vim.cmd.packadd("nvim-treesitter")
      vim.cmd("TSUpdate")
    end
  end,
})

local function gh(repo, version)
  return { src = "https://github.com/" .. repo, version = version }
end

vim.pack.add({
  -- misc
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  gh("christoomey/vim-tmux-navigator"),

  -- editor
  gh("folke/which-key.nvim"),
  gh("nvim-treesitter/nvim-treesitter", "main"),
  gh("nvim-treesitter/nvim-treesitter-textobjects", "main"),
  gh("nvim-mini/mini.nvim"),
  gh("gpanders/nvim-parinfer"),

  -- lsp (servers and formatters are installed by mise)
  gh("stevearc/conform.nvim"),
  gh("neovim/nvim-lspconfig"),
}, { confirm = false })

vim.cmd.colorscheme("catppuccin-frappe")
require("editor")
require("lsp")
require("repl")
