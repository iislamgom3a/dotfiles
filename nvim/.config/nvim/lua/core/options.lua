vim.o.relativenumber = false
vim.o.wrap = false
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.tabwidth = 4
vim.o.expandtab = true
vim.o.swapfile = false
vim.o.clipboard = "unnamedplus"
vim.o.mouse = "a"
vim.o.writebackup = false
vim.o.scrolloff = 15
vim.o.colorcolumn = "88"
vim.o.signcolumn = "yes"
vim.autoindent = true
vim.o.winborder = "rounded"
vim.o.cursorline = false

-- format on save is disabled globally in init.lua (after lazy.setup)
-- keep it enabled for these filetypes
vim.api.nvim_create_autocmd("FileType", {
	pattern = "python",
	callback = function()
		vim.b.autoformat = true
	end,
})

-- show markdown as raw text
vim.api.nvim_create_autocmd("FileType", {
	pattern = "markdown",
	callback = function()
		vim.opt_local.conceallevel = 0
		vim.opt_local.concealcursor = ""
	end,
})

-- if not vim.env.XAUTHORITY or vim.env.XAUTHORITY == "" then
--     local auth = vim.fn.glob(
--         "/run/user/" .. vim.fn.getuid() .. "/.mutter-Xwaylandauth.*"
--     )
--
--     if auth ~= "" then
--         vim.env.XAUTHORITY = auth
--     end
-- end
