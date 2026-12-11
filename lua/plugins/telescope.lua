vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
})

require("telescope").setup({
  extensions = {
    fzf = {
      fuzzy = true,
      override_generic_sorter = true,
      override_file_sorter = true,
      case_mode = "smart_case",
    },
  },

  defaults = {
    file_ignore_patterns = {
      "__pycache__/", "__pycache__/*",

      "build/",       "gradle/", "node_modules/", "node_modules/*", "obj/Debug",
      "smalljre_*/*", "target/", "vendor/*",      "bin/Debug",      "venv/",

      ".dart_tool/", ".git/", ".github/", ".gradle/",".idea/", ".vscode/",

      "%.sqlite3", "%.ipynb", "%.lock", "%.pdb",   "%.so",
      "%.dll",     "%.class", "%.exe",  "%.cache", "%.pdf",  "%.dylib",
      "%.jar",     "%.docx",  "%.met",  "%.burp",  "%.mp4",  "%.mkv",   "%.rar",
      "%.zip",     "%.7z",    "%.tar",  "%.bz2",   "%.epub", "%.flac",  "%.tar.gz",
    },

    prompt_prefix = "🔎 ",
    selection_caret = "➤ ",
    entry_prefix = "  ",
    winblend = 0,
    border = {},
    borderchars = {'─', '│', '─', '│', '┌', '┐', '┘', '└'}, -- │ ─ ╭ ╮ ╰ ╯
    color_devicons = true,
    use_less = true,
  },
})

-- pcall: se o make falhar, o Telescope continua funcionando com o sorter padrão
pcall(require("telescope").load_extension, "fzf")

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Buscar arquivos" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Buscar no conteúdo" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Listar buffers" })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set("n", "<leader>fc", builtin.commands, {desc = "Lista comandos" })
vim.keymap.set("n", "<leader>fk", builtin.keymaps, {desc = "Lista comandos" })
