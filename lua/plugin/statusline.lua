-- https://github.com/nvim-lualine/lualine.nvim
-- Show editing mode, input source, Git changes and file details in a global statusline.

local ime_icons = {
	["com.apple.keylayout.Colemak"] = "󰌌 US",
	["com.apple.inputmethod.SCIM.ITABC"] = "拼",
}

local function make_ime_status()
	if not vim.system or vim.fn.has("mac") == 0 or vim.fn.executable("im-select") == 0 then
		return nil
	end

	local uv = vim.uv or vim.loop
	local icon = ""
	local pending = false
	local next_check = 0

	-- Reuse Lualine's refresh cycle instead of running a separate timer.
	return function()
		local now = uv.now()
		if pending or now < next_check then
			return icon
		end

		next_check = now + 2000
		pending = true
		local ok = pcall(vim.system, { "im-select" }, { text = true, timeout = 1500 }, function(result)
			pending = false
			local id = vim.trim(result.stdout or "")
			if result.code == 0 and id ~= "" then
				icon = ime_icons[id] or ""
			else
				icon = ""
			end
		end)

		if not ok then
			pending = false
			icon = ""
		end
		return icon
	end
end

local function position()
	return "%l/%L:%c"
end

return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = function()
		return {
			options = { globalstatus = true },
			sections = {
				lualine_a = { "mode", make_ime_status() },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { "filename" },
				lualine_x = {}, -- File metadata is grouped in section Y.
				lualine_y = { "filesize", "encoding", "fileformat", "filetype" },
				lualine_z = { position, "progress", "selectioncount" },
			},
		}
	end,
}
