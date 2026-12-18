-- https://github.com/catgoose/nvim-colorizer.lua
-- The fastest Neovim colorizer

return {
	"catgoose/nvim-colorizer.lua",
	main = "colorizer",
	opts = {
		options = {
			parsers = {
				hex = { default = false, rgb = true, rrggbb = true, aarrggbb = true },
				names = { enable = true },
				tailwind = { enable = true },
			},
		},
	},
}
