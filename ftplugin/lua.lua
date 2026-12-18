-- Resolve both module.lua and module/init.lua with gf.
local root = vim.fs.joinpath(vim.fn.stdpath("config"), "lua")
vim.opt_local.suffixesadd:prepend({ ".lua", "/init.lua" })
vim.opt_local.path:prepend({ root, vim.fs.joinpath(root, "plugin", "**") })
