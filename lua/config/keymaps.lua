vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local map = vim.keymap.set
local nvo = { "n", "v", "o" }

-- Colemak navigation. Keep mappings non-recursive so the right-hand keys
-- retain their built-in meanings even when mapped elsewhere.
map(nvo, "u", "k", { desc = "Move up" })
map(nvo, "e", "j", { desc = "Move down" })
map(nvo, "n", "h", { desc = "Move left" })
map(nvo, "i", "l", { desc = "Move right" })
map(nvo, "U", "5k", { desc = "Move up five lines" })
map(nvo, "E", "5j", { desc = "Move down five lines" })
map(nvo, "N", "0", { desc = "Go to line start" })
map(nvo, "I", "$", { desc = "Go to line end" })
map(nvo, "gu", "gk", { desc = "Move up one display line" })
map(nvo, "ge", "gj", { desc = "Move down one display line" })
map(nvo, "h", "e", { desc = "Go to end of word" })
map(nvo, "<C-U>", "5<C-Y>", { desc = "Scroll up five lines" })
map(nvo, "<C-E>", "5<C-E>", { desc = "Scroll down five lines" })
map(nvo, "<C-C>", "zz", { desc = "Center the cursor line" })

-- Editing
map(nvo, "k", "i", { desc = "Insert or start an inner text object" })
map(nvo, "K", "I", { desc = "Insert at first nonblank character" })
map(nvo, "l", "u", { desc = "Undo" })
map("n", "<C-Z>", ":u<CR>", { desc = "Undo" })
map("n", "Y", "y$", { desc = "Yank to line end" })
map("v", "Y", '"+y', { desc = "Copy selection to system clipboard" })
map(nvo, "P", ":pu<CR>", { desc = "Put below current line" })
map(nvo, "gl", "gu", { desc = "Convert to lowercase" })
map(nvo, "gL", "gU", { desc = "Convert to uppercase" })
map(nvo, "`", "~", { desc = "Toggle case" })
map("n", "<", "<<", { desc = "Indent left" })
map("n", ">", ">>", { desc = "Indent right" })

-- Search and substitution
map(nvo, "-", "N", { desc = "Search in the opposite direction" })
map(nvo, "=", "n", { desc = "Repeat the last search" })
map(nvo, "<leader><CR>", ":nohlsearch<CR>", { desc = "Clear search highlighting" })
map(nvo, "<leader>dw", [[/\(\<\w\+\>\)\_s*\1]], { desc = "Find adjacent duplicate words" })
map("n", [[\s]], ":%s//g<left><left>", { desc = "Substitute across the file" })
map("v", [[\s]], ":s//g<left><left>", { desc = "Substitute in selection" })

-- Commands and toggles
map(nvo, ";", ":", { desc = "Enter command line" })
map(nvo, "S", ":w<CR>", { desc = "Save file" })
map(nvo, "Q", ":q<CR>", { desc = "Quit window" })
map(nvo, "<leader>sc", ":set spell!<CR>", { desc = "Toggle spell checking" })
map(nvo, "<leader>sw", ":set wrap!<CR>", { desc = "Toggle line wrapping" })
map(nvo, "<leader>.", "@:", { desc = "Repeat last Ex command" })
map(nvo, "<leader>r", ":source $MYVIMRC<CR>", { desc = "Source init.lua" })
map(nvo, "tx", ":r !figlet ", { desc = "Insert figlet output" })
map(nvo, "<F10>", ":Inspect<CR>", { desc = "Inspect highlight groups" })
map(nvo, "<leader>m", "@@", { desc = "Repeat last macro" })

-- Use per-command split directions to preserve splitbelow and splitright.
map(nvo, "s", "<nop>", { desc = "Reserve split prefix" })
map(nvo, "su", "<Cmd>aboveleft split<CR>", { desc = "Split above" })
map(nvo, "se", "<Cmd>belowright split<CR>", { desc = "Split below" })
map(nvo, "sn", "<Cmd>aboveleft vsplit<CR>", { desc = "Split left" })
map(nvo, "si", "<Cmd>belowright vsplit<CR>", { desc = "Split right" })

-- Window navigation and layout
map(nvo, "<leader>w", "<C-W>w", { desc = "Focus next window" })
map(nvo, "<leader>u", "<C-W>k", { desc = "Focus window above" })
map(nvo, "<leader>e", "<C-W>j", { desc = "Focus window below" })
map(nvo, "<leader>n", "<C-W>h", { desc = "Focus window to the left" })
map(nvo, "<leader>i", "<C-W>l", { desc = "Focus window to the right" })
map(nvo, "sh", "<C-W>K", { desc = "Move window to top" })
map(nvo, "sv", "<C-W>H", { desc = "Move window to far left" })
map(nvo, "sr", "<C-W>x", { desc = "Exchange windows" })
map(nvo, "smu", "<C-W>K", { desc = "Move window to top" })
map(nvo, "sme", "<C-W>J", { desc = "Move window to bottom" })
map(nvo, "smn", "<C-W>H", { desc = "Move window to far left" })
map(nvo, "smi", "<C-W>L", { desc = "Move window to far right" })

-- Window resizing
map(nvo, "<up>", ":res +5<CR>", { desc = "Increase window height" })
map(nvo, "<down>", ":res -5<CR>", { desc = "Decrease window height" })
map(nvo, "<left>", ":vertical resize-5<CR>", { desc = "Decrease window width" })
map(nvo, "<right>", ":vertical resize+5<CR>", { desc = "Increase window width" })

local function close_window_below()
	local ok, trouble = pcall(require, "trouble")
	if ok then
		trouble.close()
	end

	-- Resolve the target after Trouble closes. At the bottom, winnr("j")
	-- returns the current window, which must stay open.
	local below = vim.fn.winnr("j")
	if below ~= vim.fn.winnr() then
		vim.cmd(below .. "close")
	end
end

map("n", "<leader>q", close_window_below, { silent = true, desc = "Close Trouble and the window below" })

-- Tabs
map(nvo, "tu", ":tabe<CR>", { desc = "Open new tab" })
map(nvo, "te", ":winc T<CR>", { desc = "Move window to new tab" })
map(nvo, "tn", ":-tabnext<CR>", { desc = "Previous tab" })
map(nvo, "ti", ":+tabnext<CR>", { desc = "Next tab" })
map(nvo, "tmn", ":-tabmove<CR>", { desc = "Move tab left" })
map(nvo, "tmi", ":+tabmove<CR>", { desc = "Move tab right" })

-- Command line
map("c", "<C-A>", "<Home>", { desc = "Go to command start" })
map("c", "<C-O>", "<End>", { desc = "Go to command end" })
map("c", "<C-U>", "<Up>", { desc = "Previous history entry" })
map("c", "<C-E>", "<Down>", { desc = "Next history entry" })
map("c", "<C-B>", "<S-Left>", { desc = "Move back one word" })
map("c", "<C-W>", "<S-Right>", { desc = "Move forward one word" })
map("c", "<C-L>", "<C-W>", { desc = "Delete previous word" })
map("c", "<C-H>", "<C-U>", { desc = "Delete to command start" })

-- Insert mode
map("i", "<C-A>", "<ESC>A", { desc = "Append at line end" })
map("i", "<C-V>", "<C-R>*", { desc = "Paste from the selection register" })
map("i", "<C-Z>", "<C-O>:u<CR>", { desc = "Undo" })
map("i", "<C-J>", "<C-U>", { desc = "Delete back to insert start" })
map("i", "<C-L>", "<C-W>", { desc = "Delete previous word" })
map("i", "<C-M>", "<Right>", { desc = "Move right" })
map("i", "<C-K>", "<Left>", { desc = "Move left" })

local function move_char_before_dollar()
	local cursor = vim.api.nvim_win_get_cursor(0)
	local col = cursor[2]
	local line = vim.api.nvim_get_current_line()

	-- Cursor columns are byte offsets. Match a whole character before slicing.
	local char = vim.fn.matchstr(line:sub(col + 1), "^.")
	local next_byte = col + #char + 1
	local dollar = line:find("$", next_byte, true)
	if not dollar or dollar == next_byte then
		return
	end

	local middle = line:sub(next_byte, dollar - 1)
	vim.api.nvim_set_current_line(line:sub(1, col) .. middle .. char .. line:sub(dollar))
	vim.api.nvim_win_set_cursor(0, cursor)
end

map("i", "<C-y>", move_char_before_dollar, { silent = true, desc = "Move character before the next $" })

-- Terminal mode
map("t", "<C-N>", [[<C-\><C-N>]], { silent = true, desc = "Leave terminal input mode" })
map("t", "<C-O>", [[<C-\><C-N><C-O>]], { silent = true, desc = "Leave terminal input mode and jump back" })
