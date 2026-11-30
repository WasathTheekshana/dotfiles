-- macOS: make sure Homebrew and Go-installed binaries (gopls, dlv, ...) are visible,
-- even when Neovim is launched from a GUI or a shell without them in PATH
for _, dir in ipairs({ "/opt/homebrew/bin", vim.fn.expand("~/go/bin") }) do
	if vim.fn.isdirectory(dir) == 1 and not vim.env.PATH:find(dir, 1, true) then
		vim.env.PATH = dir .. ":" .. vim.env.PATH
	end
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.showmode = false
vim.opt.clipboard = "unnamedplus"
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.opt.inccommand = "split"
vim.opt.cursorline = true
vim.opt.scrolloff = 15
vim.opt.hlsearch = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
