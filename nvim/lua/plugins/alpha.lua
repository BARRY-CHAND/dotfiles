return {
	{
		"goolord/alpha-nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = "VimEnter",
		config = function()
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")

			-- dashboard.section.header.val = {
			--   [[██████╗  █████╗ ██████╗ ██████╗ ██╗   ██╗]],
			--   [[██╔══██╗██╔══██╗██╔══██╗██╔══██╗╚██╗ ██╔╝]],
			--   [[██████╔╝███████║██████╔╝██████╔╝ ╚████╔╝ ]],
			--   [[██╔══██╗██╔══██║██╔══██╗██╔══██╗  ╚██╔╝  ]],
			--   [[██████╔╝██║  ██║██║  ██║██║  ██║   ██║   ]],
			--   [[╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   ]],
			-- }

			dashboard.section.header.val = {
				[[██████╗  █████╗  ██████╗███╗   ███╗ █████╗ ███╗   ██╗]],
				[[██╔══██╗██╔══██╗██╔════╝████╗ ████║██╔══██╗████╗  ██║]],
				[[██████╔╝███████║██║     ██╔████╔██║███████║██╔██╗ ██║]],
				[[██╔═══╝ ██╔══██║██║     ██║╚██╔╝██║██╔══██║██║╚██╗██║]],
				[[██║     ██║  ██║╚██████╗██║ ╚═╝ ██║██║  ██║██║ ╚████║]],
				[[╚═╝     ╚═╝  ╚═╝ ╚═════╝╚═╝     ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝]],
			}

			dashboard.section.buttons.val = {
				dashboard.button("a", "  New file", ":ene <BAR> startinsert <CR>"),
				dashboard.button("f", "󰍉  Find file", ":Telescope find_files<CR>"),
				dashboard.button("e", "  Browse cwd", ":Neotree filesystem reveal left<CR>"),
				--dashboard.button("r", "  Browse src", ":e ~/.local/src/<CR>"),
				--dashboard.button("s", "󰯂  Browse scripts", ":e ~/scripts/<CR>"),
				dashboard.button("c", "  Config", ":e ~/.config/nvim/<CR>"),
				dashboard.button("m", "  Mappings", ":e ~/.config/nvim/lua/mappings.lua<CR>"),
				dashboard.button("p", "  Plugins", ":Lazy<CR>"),
				dashboard.button("q", "󰅙  Quit", ":q!<CR>"),
			}

			dashboard.section.footer.val = function()
				local stats = require("lazy").stats()
				local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
				return "⚡ Loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms .. "ms"
			end

			dashboard.section.buttons.opts.hl = "Keyword"
			dashboard.opts.opts.noautocmd = true
			alpha.setup(dashboard.opts)
		end,
	},
}
