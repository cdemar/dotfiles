-- Start screen shown when Neovim opens with no file.
-- Each "SPC ..." button shows a real keymap: press Enter on the line, or type the keys.
return {
	"goolord/alpha-nvim",
	event = "VimEnter",
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		dashboard.section.header.val = {
			"                                                       ",
			"   ███▄    █ ▓█████  ▒█████   ██▒   █▓ ██▓ ███▄ ▄███▓  ",
			"   ██ ▀█   █ ▓█   ▀ ▒██▒  ██▒▓██░   █▒▓██▒▓██▒▀█▀ ██▒  ",
			"  ▓██  ▀█ ██▒▒███   ▒██░  ██▒ ▓██  █▒░▒██▒▓██    ▓██░  ",
			"  ▓██▒  ▐▌██▒▒▓█  ▄ ▒██   ██░  ▒██ █░░░██░▒██    ▒██   ",
			"  ▒██░   ▓██░░▒████▒░ ████▓▒░   ▒▀█░  ░██░▒██▒   ░██▒  ",
			"  ░ ▒░   ▒ ▒ ░░ ▒░ ░░ ▒░▒░▒░    ░ ▐░  ░▓  ░ ▒░   ░  ░  ",
			"  ░ ░░   ░ ▒░ ░ ░  ░  ░ ▒ ▒░    ░ ░░   ▒ ░░  ░      ░  ",
			"     ░   ░ ░    ░   ░ ░ ░ ▒       ░░   ▒ ░░      ░     ",
			"           ░    ░  ░    ░ ░        ░   ░         ░     ",
			"                                  ░                    ",
		}

		-- A button with no command runs the keymap it shows, so the menu
		-- never drifts out of step with snacks.lua and the other plugin files.
		local button = dashboard.button
		dashboard.section.buttons.val = {
			button("e", "  New file", "<cmd>ene <BAR> startinsert<CR>"),
			button("SPC SPC", "  Find anything"),
			button("SPC f f", "󰱼  Find file"),
			button("SPC f r", "  Recent files"),
			button("SPC f s", "  Search text"),
			button("SPC f t", "  Find todos"),
			button("SPC f n", "  Neovim config"),
			button("l", "󰒲  Plugins", "<cmd>Lazy<CR>"),
			button("m", "  Language servers", "<cmd>Mason<CR>"),
			button("q", "  Quit", "<cmd>qa<CR>"),
		}

		-- Plugin count and startup time, filled in once lazy.nvim has finished.
		dashboard.section.footer.val = "Loading..."
		vim.api.nvim_create_autocmd("User", {
			pattern = "LazyVimStarted",
			once = true,
			callback = function()
				local stats = require("lazy").stats()
				local ms = math.floor(stats.startuptime + 0.5)
				dashboard.section.footer.val = stats.loaded
					.. " / "
					.. stats.count
					.. " plugins loaded in "
					.. ms
					.. " ms"
				pcall(vim.cmd.AlphaRedraw)
			end,
		})

		alpha.setup(dashboard.opts)

		-- No folding on the start screen
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "alpha",
			callback = function()
				vim.opt_local.foldenable = false
			end,
		})
	end,
}
