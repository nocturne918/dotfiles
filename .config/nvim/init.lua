-- ─── Core options ───
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true
vim.opt.clipboard = "unnamedplus"
vim.opt.mouse = "a"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.termguicolors = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.timeoutlen = 300
vim.opt.updatetime = 200
vim.opt.signcolumn = "yes"

vim.g.mapleader = " "

-- ─── Appearance ───
vim.cmd.colorscheme("vim")
vim.cmd(":hi StatusLine guibg=NONE")
vim.api.nvim_set_hl(0, "LineNr", { fg = "#5a5a5a" })
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#ffffff", bold = true })

-- ─── Leader keymaps ───
local map = vim.keymap.set

map("n", "<leader>w", ":w<CR>", { desc = "Save" })
map("n", "<leader>q", ":quit<CR>", { desc = "Quit" })
map("n", "<leader>x", ":xit<CR>", { desc = "Save and quit" })
map("n", "<leader>e", ":Explore<CR>", { desc = "File explorer" })
map("n", "<leader>ff", ":find ", { desc = "Find file" })
map("n", "<leader>fg", ":grep ", { desc = "Grep" })
map("n", "<leader>fb", ":buffers<CR>:buffer ", { desc = "Buffers" })
map("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" })
map("n", "<leader>n", ":bnext<CR>", { desc = "Next buffer" })
map("n", "<leader>p", ":bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>lf", vim.lsp.buf.format, { desc = "Format" })
map("n", "<leader>c", ":nohlsearch<CR>", { desc = "Clear search highlight" })

-- ─── Window navigation ───
map("n", "<A-h>", "<C-w>h", { desc = "Window left" })
map("n", "<A-j>", "<C-w>j", { desc = "Window down" })
map("n", "<A-k>", "<C-w>k", { desc = "Window up" })
map("n", "<A-l>", "<C-w>l", { desc = "Window right" })
map("n", "<A-=>", "<C-w>=", { desc = "Equalize windows" })
map("n", "<A-->", "<C-w>_", { desc = "Maximize height" })

-- ─── Move lines (visual mode) ───
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

-- ─── Better search ───
map("n", "n", "nzzzv", { desc = "Center on next match" })
map("n", "N", "Nzzzv", { desc = "Center on prev match" })

-- ─── Quickfix ───
map("n", "<leader>co", ":copen<CR>", { desc = "Open quickfix" })
map("n", "<leader>cc", ":cclose<CR>", { desc = "Close quickfix" })
map("n", "<leader>cn", ":cnext<CR>", { desc = "Next quickfix" })
map("n", "<leader>cp", ":cprevious<CR>", { desc = "Prev quickfix" })

-- ─── Status line ───
function _G.statusline()
  local mode = vim.api.nvim_get_mode().mode:sub(1,1)
  local filename = vim.fn.expand("%:t")
  if filename == "" then filename = "[No Name]" end
  local modified = vim.bo.modified and " [+]" or ""
  local lsp = next(vim.lsp.get_clients({ bufnr = 0 })) and " LSP" or ""
  local line = vim.fn.line(".")
  local col = vim.fn.virtcol(".")
  local total = vim.fn.line("$")
  return string.format(" %s  %s%s%s │ %d:%d / %d", mode, filename, modified, lsp, line, col, total)
end
vim.o.statusline = "%!v:lua.statusline()"
vim.o.laststatus = 2

-- ─── LSP ───
vim.lsp.enable({ "lua_ls" })

-- LSP keymaps
map("n", "K", vim.lsp.buf.hover, { desc = "Hover docs" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
map("n", "gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })
map("n", "gr", vim.lsp.buf.references, { desc = "References" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })

-- LSP inlay hints
vim.lsp.inlay_hint.enable(true)

-- ─── Completions (built-in) ───
vim.o.completeopt = "menuone,noselect"

-- Tab through completion menu
map("i", "<Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-n>"
  end
  return "<Tab>"
end, { expr = true, desc = "Next completion" })

map("i", "<S-Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-p>"
  end
  return "<S-Tab>"
end, { expr = true, desc = "Prev completion" })

-- Accept with Enter
map("i", "<CR>", function()
  if vim.fn.pumvisible() == 1 then
    return vim.fn.complete_info().selected ~= -1 and "<C-y>" or "<C-e><CR>"
  end
  return "<CR>"
end, { expr = true, desc = "Accept completion" })

-- ─── Grep with quickfix ───
map("n", "<leader>sg", function()
  local word = vim.fn.expand("<cword>")
  vim.ui.input({ prompt = "Grep: ", default = word }, function(input)
    if input and input ~= "" then
      vim.cmd("grep -r " .. vim.fn.shellescape(input) .. " .")
      vim.cmd("copen")
    end
  end)
end, { desc = "Smart grep" })

-- ─── Netrw (built-in file explorer) ───
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3   -- tree view
vim.g.netrw_browse_split = 4    -- open in previous window
vim.g.netrw_winsize = 25

-- ─── Highlight yank ───
vim.api.nvim_create_autocmd("TextYankPost", {
  pattern = "*",
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 })
  end,
})

-- ─── Trim trailing whitespace on save ───
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function()
    vim.cmd("%s/\\s\\+$//e")
  end,
})
