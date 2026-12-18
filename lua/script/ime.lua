local M = {}
local enabled = vim.fn.has("mac") == 1 and vim.fn.executable("im-select") == 1
local english = vim.g.default_input_method or "com.apple.keylayout.Colemak"
local chinese = vim.g.chinese_input_method or "com.apple.inputmethod.SCIM.ITABC"
local ime_icons = { [english] = "󰌌 US", [chinese] = "拼" }

local function switch(id)
	local result = vim.system({ "im-select", id }, { text = true }):wait(1000)
	if result.code ~= 0 then
		vim.notify("Cannot switch input method to " .. id, vim.log.levels.WARN)
	end
end

local function setup()
	if not enabled then
		return
	end
	vim.api.nvim_create_autocmd("InsertLeave", {
		group = vim.api.nvim_create_augroup("ConfigIme", { clear = true }),
		desc = "Restore the default keyboard layout for Normal mode",
		callback = function()
			switch(english)
		end,
	})
	vim.keymap.set("i", "nei", function()
		switch(chinese)
	end, { desc = "Switch to Chinese input" })
end

function M.status()
	if not enabled then
		return nil
	end

	local uv = vim.uv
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

setup()
return M
