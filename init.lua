local config_root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h")
local local_config = config_root .. "/local.lua"

if vim.fn.filereadable(local_config) ~= 1 then
	error("Missing local.lua. Copy local.lua.example to local.lua and edit per machine.")
end

dofile(local_config)

require("options")
require("keymaps_general")
require("yank")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", lazypath })
	local lockfile = table.concat(vim.fn.readfile(config_root .. "/lazy-lock.json"), "\n")
	vim.fn.system({ "git", "-C", lazypath, "checkout", vim.json.decode(lockfile)["lazy.nvim"].commit })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},
	change_detection = {
		notify = false,
	},
	performance = {
		rtp = {
			disabled_plugins = { "gzip", "tarPlugin", "zipPlugin", "tutor", "netrwPlugin" },
		},
	},
})
