-- Plugins for improving the editor experience

local map = require("map")

-- which-key provides hints/menus to visualise keybindings
require("which-key").setup({ icons = { mappings = false } })

-- treesitter is for syntax highlighting and smart text objects
local treesitter = require("nvim-treesitter")
treesitter.install({ "bash", "json", "lua", "markdown", "python", "rust", "vim", "vimdoc", "yaml" })

local function start_treesitter(buf, lang)
  if not vim.api.nvim_buf_is_valid(buf) or not pcall(vim.treesitter.start, buf, lang) then
    return
  end
  vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

  -- incremental selection
  map({ "n", "x" }, "<CR>", function()
    vim.treesitter.select("parent", vim.v.count1)
  end, { buffer = buf, desc = "Expand selection" })
  map("x", "<BS>", function()
    vim.treesitter.select("child", vim.v.count1)
  end, { buffer = buf, desc = "Shrink selection" })
end

vim.api.nvim_create_autocmd("FileType", {
  desc = "Start treesitter, installing the parser first if needed",
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if not lang or vim.bo[ev.buf].buftype ~= "" then
      return
    elseif vim.treesitter.language.add(lang) then
      start_treesitter(ev.buf, lang)
    elseif vim.list_contains(treesitter.get_available(), lang) then
      treesitter.install(lang):await(vim.schedule_wrap(function()
        start_treesitter(ev.buf, lang)
      end))
    end
  end,
})

-- mini.nvim is a set of small utilities for improving the editor
require("mini.icons").setup()
require("mini.move").setup()
require("mini.surround").setup()
require("mini.extra").setup()
require("mini.diff").setup()
require("mini.jump").setup()
require("mini.completion").setup()
require("mini.cmdline").setup()

require("mini.files").setup({ mappings = { go_in_plus = "<cr>" } })
map("n", "<leader>e", "<cmd>lua MiniFiles.open()<cr>", { desc = "[e]xplorer (mini.Files)" })

local spec_treesitter = require("mini.ai").gen_spec.treesitter
require("mini.ai").setup({
  -- use treesitter for advanced text objects
  custom_textobjects = {
    c = spec_treesitter({ a = "@class.outer", i = "@class.inner" }),
    m = spec_treesitter({ a = "@function.outer", i = "@function.inner" }),
    f = spec_treesitter({ a = "@function.outer", i = "@function.inner" }),
    a = spec_treesitter({ a = "@parameter.outer", i = "@parameter.inner" }),
  },
})

require("mini.indentscope").setup({
  symbol = "│",
  draw = { delay = 10, animation = require("mini.indentscope").gen_animation.none() },
  options = { try_as_border = true },
})

require("mini.pick").setup({
  mappings = { scroll_down = "<C-d>", scroll_up = "<C-u>", delete_left = "" }, -- <C-u> would clash
  window = { config = { width = 1000, height = 15 } },
})

-- commonly used search keymaps in top level namespace
map("n", "<leader><space>", "<cmd>Pick files<cr>", { desc = "Search files" })
map("n", "<leader>,", "<cmd>Pick buffers<cr>", { desc = "Search buffers" })
map("n", "<leader>;", "<cmd>Pick resume<cr>", { desc = "Resume last search" })
map("n", "<leader>.", "<cmd>Pick grep_live<cr>", { desc = "Live grep (workspace)" })
map("n", "<leader>/", '<cmd>Pick buf_lines scope="current"<cr>', { desc = "Fuzzy search (buffer)" })

-- <leader>s namespace is for searching with fuzzy finder (mini.pick)
map("n", "<leader>sh", "<cmd>Pick help<cr>", { desc = "[h]elp pages" })
map("n", "<leader>sf", "<cmd>Pick explorer<cr>", { desc = "[f]iles (tree view)" })
map("n", "<leader>s/", '<Cmd>Pick history scope="/"<CR>', { desc = "[/] search history" })
map("n", "<leader>s:", '<Cmd>Pick history scope=":"<CR>', { desc = "[:] command history" })
map("n", "<leader>sc", '<Cmd>Pick git_commits path="%"<CR>', { desc = "[c]ommits (file)" })
map("n", "<leader>sC", "<Cmd>Pick git_commits<CR>", { desc = "[C]ommits (workspace)" })
map("n", "<leader>sd", '<Cmd>Pick diagnostic scope="current"<CR>', { desc = "[d]iagnostics (file)" })
map("n", "<leader>sD", '<Cmd>Pick diagnostic scope="all"<CR>', { desc = "[D]iagnostics (workspace)" })
map("n", "<leader>sr", '<cmd>Pick lsp scope="references"<cr>', { desc = "[r]eferences" })
map("n", "<leader>ss", '<cmd>Pick lsp scope="document_symbol"<cr>', { desc = "[s]ymbol (file)" })
map("n", "<leader>sS", '<cmd>Pick lsp scope="workspace_symbol"<cr>', { desc = "[S]ymbol (workspace)" })
map("n", "<leader>sq", '<cmd>Pick list scope="quickfix"<cr>', { desc = "[q]uickfix list" })
map("n", "<leader>sl", '<cmd>Pick list scope="location"<cr>', { desc = "[l]ocation list" })
map("n", "<leader>sj", '<cmd>Pick list scope="jump"<cr>', { desc = "[j]ump list" })
