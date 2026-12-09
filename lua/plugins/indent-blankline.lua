vim.pack.add({
    "https://github.com/lukas-reineke/indent-blankline.nvim"
})

local ibl_import, ibl = pcall(require, "ibl")
if not ibl_import then return end

ibl.setup {

	debounce = 100,
	indent = {
		char = "▎", -- | ¦ ┆ ┊ ║ ▎
		tab_char= "▎",
		smart_indent_cap = true,
		priority = 2,
	},
	whitespace = {
		highlight = { "Whitespace", "NonText" },
		remove_blankline_trail = true,
	},
	scope = {
		enabled = true,
	},
	exclude = {
		filetypes = {
			"rust", "lspinfo", "packer", "checkhealth", "help", "man", "gitcommit", "TelescopePrompt",
			"TelescopeResults", 'startify', 'alpha', 'dashboard', 'neogitstatus', 'NvimTree', '',
		},
		buftypes = { "terminal",'nofile', },
	}
}
