local opt = vim.opt

-- Números de linha
opt.number = true
opt.relativenumber = true

-- Indentação
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true
opt.softtabstop = 2

-- Visual
opt.termguicolors = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 12
opt.winborder = 'rounded'
opt.shiftround = true
opt.title = true
opt.showbreak = '↪'
opt.breakindent = true
-- opt.completeopt:append 'popup'
opt.completeopt = 'menuone,noselect,noinsert'
opt.list = true

-- Busca
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false

-- Comportamento
opt.splitbelow = true
opt.splitright = true
opt.clipboard = "unnamedplus"
opt.updatetime = 250
opt.undofile = true
opt.confirm = true
opt.updatetime = 400

-- dobrar/recolher blocos
opt.foldmethod = 'expr'
opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Linha guia de coluna
opt.colorcolumn = "79"
vim.g.loaded_python3_provider = 0

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "text", "markdown" },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = "pt_br"
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end,
})
