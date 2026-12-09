-- Hook de build: precisa ser registrado ANTES de qualquer vim.pack.add
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if kind ~= "install" and kind ~= "update" then return end

    if name == "nvim-treesitter" then
      if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
      vim.cmd("TSUpdate")
    elseif name == "telescope-fzf-native.nvim" then
      vim.system({ "make" }, { cwd = ev.data.path }):wait()
    end
  end,
})

-- A ordem importa em um caso: o tema vem antes do lualine
local modules = {
  "colorscheme",
  "lualine",
  "alpha",
  "telescope",
  "neo-tree",
  "treesitter",
  "treesitter-textobjects",
  "mason",
  "completion",
  "conform",
  "gitsigns",
  "indent-blankline",
  "lazygit",
  "autopairs",
  "markdown",
  "neotest",
  "smear-cursor",
  "toggleterm",
}

for _, m in ipairs(modules) do
  local ok, err = pcall(require, "plugins." .. m)
  if not ok then
    vim.notify("Erro em plugins." .. m .. ":\n" .. err, vim.log.levels.ERROR)
  end
end
