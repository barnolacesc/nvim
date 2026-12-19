-- Offline, opt-in Linux profile. Invoke via the documented --clean -u command.
-- Keep it self-contained: the normal init.lua downloads Lazy on first start.
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.corporate_offline = true
vim.opt.runtimepath = { vim.env.VIMRUNTIME }
vim.opt.packpath = { vim.env.VIMRUNTIME }
vim.opt.loadplugins = false
vim.opt.exrc = false
vim.opt.modeline = false
vim.opt.modelines = 0
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.undofile = false
vim.opt.shadafile = "NONE"
vim.opt.clipboard = ""
vim.opt.number = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.signcolumn = "yes"
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Familiar mappings without importing plugins, invoking a shell or setting Git identity.
vim.keymap.set("n", "<leader>w", "<cmd>write<cr>", { desc = "Save" })
vim.keymap.set("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit" })
vim.keymap.set("n", "<leader>ff", ":find ", { desc = "Find file on path" })
for _, direction in ipairs({ "h", "j", "k", "l" }) do
  vim.keymap.set("n", "<C-" .. direction .. ">", "<C-w>" .. direction)
end
