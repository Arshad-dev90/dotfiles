-- return {
--   "folke/tokyonight.nvim",
--   lazy = false,
--   priority = 1000,
--   opts = {
--     style = "moon",
--     transparent = true,
--   },
--   config = function(_, opts)
--     require("tokyonight").setup(opts)
--     vim.cmd("colorscheme tokyonight")
--   end,
-- }

-- lua/plugins/rose-pine.lua
-- return {
-- 	"rose-pine/neovim",
-- 	name = "rose-pine",
-- 	config = function()
-- 		vim.cmd("colorscheme rose-pine")

-- 		vim.cmd([[
--       highlight Normal       guibg=NONE ctermbg=NONE
--       highlight NormalNC     guibg=NONE ctermbg=NONE
--       highlight NormalFloat  guibg=NONE ctermbg=NONE
--       highlight FloatBorder  guibg=NONE ctermbg=NONE
--       highlight Pmenu        guibg=NONE ctermbg=NONE
--       highlight SignColumn   guibg=NONE ctermbg=NONE
--       highlight VertSplit    guibg=NONE ctermbg=NONE
--     ]])
-- 	end,
-- }

return {
	"vague2k/vague.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("vague").setup({
			transparent = false,
			bold = true,
			italic = true,
			style = {
				boolean = "bold",
				number = "none",
				float = "none",
				error = "bold",
				comments = "italic",
				conditionals = "none",
				functions = "none",
				headings = "bold",
				operators = "none",
				strings = "italic",
				variables = "none",

				keywords = "none",
				keyword_return = "italic",
				keywords_loop = "none",
				keywords_label = "none",
				keywords_exception = "none",

				builtin_constants = "bold",
				builtin_functions = "none",
				builtin_types = "bold",
				builtin_variables = "none",
			},

			plugins = {
				cmp = { match = "bold", match_fuzzy = "bold" },
				dashboard = { footer = "italic" },
				lsp = {
					diagnostic_error = "bold",
					diagnostic_hint = "none",
					diagnostic_info = "italic",
					diagnostic_ok = "none",
					diagnostic_warn = "bold",
				},
				neotest = { focused = "bold", adapter_name = "bold" },
				telescope = { match = "bold" },
			},

			-- Minimalist, dark palette: greys & whites first, subtle accents
			colors = {
				bg = "#0f1112", -- deep charcoal (editor background)
				fg = "#e6e6e6", -- near-white primary text
				floatBorder = "#2a2d30",
				line = "#151617", -- gutter / subtle separators
				comment = "#6b7076", -- muted grey
				builtin = "#c8cbd0", -- soft light grey
				func = "#98a8a6", -- muted teal-ish grey for functions
				string = "#c7a77b", -- warm, restrained beige for strings
				number = "#9fa6b2", -- cool grey-lavender for numbers
				property = "#bfc3c8", -- properties / meta
				constant = "#aeb3bb",
				parameter = "#b9b2b9",
				visual = "#222426", -- selection / visual mode
				error = "#e06c75", -- soft red (stands out but not neon)
				warning = "#d8b36a", -- muted warm yellow
				hint = "#6f9ed6", -- calm blue for hints
				operator = "#aab3ba",
				keyword = "#8f9fb0", -- low-saturation blue-grey
				type = "#93a48f", -- subtle desaturated green
				search = "#26313b", -- darker blue for search highlight
				plus = "#7faea0",
				delta = "#d8b36a",
			},

			-- small targeted highlight tweaks to improve minimal look & contrast
			on_highlights = function(highlights, colors)
				-- keep names concise; return table modifications accepted by vague
				highlights.CursorLine = { bg = colors.line }
				highlights.VertSplit = { fg = colors.line }
				highlights.CursorLineNr = { fg = colors.fg, bold = true }
				highlights.LineNr = { fg = "#3b3f42" }

				-- popup / completion menu
				highlights.Pmenu = { bg = colors.floatBorder, fg = colors.fg }
				highlights.PmenuSel = { bg = colors.visual, fg = colors.fg, bold = true }

				-- Telescope
				highlights.TelescopeSelection = { bg = colors.visual, bold = true }
				highlights.TelescopePromptPrefix = { fg = colors.hint }
				highlights.TelescopePromptCounter = { fg = colors.comment }

				-- search & matches
				highlights.Search = { bg = colors.search, fg = colors.fg }
				highlights.IncSearch = { bg = colors.hint, fg = colors.bg }

				-- floating windows / borders
				highlights.NormalFloat = { bg = "#141516", fg = colors.fg }
				highlights.FloatBorder = { fg = colors.floatBorder }

				-- Git signs, diff
				highlights.DiffAdd = { fg = "#7faea0" }
				highlights.DiffChange = { fg = "#d8b36a" }
				highlights.DiffDelete = { fg = colors.error }
			end,
		})

		vim.cmd("colorscheme vague")
	end,
}
