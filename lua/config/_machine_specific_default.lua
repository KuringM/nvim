-- Copied once to lua/machine_specific.lua. Keep local overrides there.
vim.g.snips_author = "Kuring"

local python = vim.fs.joinpath(vim.fn.stdpath("data"), "py3nvim", "bin", "python")
if vim.fn.executable(python) == 1 then
	vim.g.python3_host_prog = python
end

-- Optional overrides for FlutterRun and the Markdown preview browser.
-- vim.g.flutter_default_device = "iPhone"
-- vim.g.flutter_run_args = "--flavor dev"
-- vim.g.mkdp_browser = "chromium"
