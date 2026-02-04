return {
	"nvim-mini/mini.nvim",
	version = false,
	config = function()
		-- Surround text objects with brackets, quotes, tags, etc.
		require("mini.surround").setup({
			-- You can customize mappings if you like
			mappings = {
				add = "gza", -- add surrounding
				delete = "gzd", -- delete surrounding
				replace = "gzr", -- replace surrounding
				update_n_lines = "gzn", -- update surrounding across lines
				find = "gzf", -- find surrounding
				find_left = "gzF", -- find left
				highlight = "gzh", -- highlight surrounding
			},
		})

		-- Commenting lines or blocks easily
		require("mini.comment").setup({
			options = {
				-- Whether to ignore empty lines
				ignore_blank_line = true,
			},
		})

		-- Add text-object selections intelligently (like function, sentence, paragraph)
		require("mini.ai").setup({
			custom_textobjects = nil,
			n_lines = 500,
		})

		-- Auto pairs and autopopup for things like brackets
		require("mini.pairs").setup({
			mappings = {
				-- you can disable or remap things if you want
			},
		})
		require("mini.icons").setup({})
	end,
}
