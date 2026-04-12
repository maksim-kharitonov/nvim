-- hot-keys
-- move selection in normal mode
-- :m = move
-- . = current line
-- +1 = down for 1 line
-- <CR> = press Enter
-- == = format current line
vim.keymap.set("n", "<A-j>", ":m . +1<CR>==")
vim.keymap.set("n", "<A-k>", ":m . -2<CR>==")
-- move selection in visual mode
-- :m = move
-- '< = selection
-- -2 = up for 2 strings
-- <CR> = press Enter
-- gv = reselect last selection
-- =  = format selection
-- gv = reselect last selection again
vim.keymap.set("v", "<A-j>", ":m '<+1<CR>gv=gv")
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv")
-- move selection with indent
vim.keymap.set("v", "<A-h>", "<gv")
vim.keymap.set("v", "<A-l>", ">gv")
-- telescope navigation hot-keys
vim.keymap.set("n", "<leader>ff", function() require("telescope.builtin").find_files() end)
vim.keymap.set("n", "<leader>fg", function() require("telescope.builtin").live_grep() end)
vim.keymap.set("n", "<leader>fb", function() require("telescope.builtin").buffers() end)
vim.keymap.set("n", "<leader>bd", ":bd<CR>") -- close current buffer
vim.keymap.set("n", "<leader>bD", ":%bd|e#<CR>") -- close all buffers except current
vim.keymap.set("n", "<S-h>", ":bprevious<CR>")
vim.keymap.set("n", "<S-l>", ":bnext<CR>")
vim.keymap.set("n", "<leader>ds", function() require("telescope.builtin").lsp_document_symbols() end)
vim.keymap.set("n", "<leader>ws", function() require("telescope.builtin").lsp_workspace_symbols() end)
vim.keymap.set("n", "<leader>dd", function() require("telescope.builtin").diagnostics() end)
-- telescope lsp navigation
vim.keymap.set("n", "gd", function() require("telescope.builtin").lsp_definitions() end)
vim.keymap.set("n", "gr", function() require("telescope.builtin").lsp_references() end)
vim.keymap.set("n", "gi", function() require("telescope.builtin").lsp_implementations() end)
vim.keymap.set("n", "gt", function() require("telescope.builtin").lsp_type_definitions() end)
-- LSP hotkeys
vim.keymap.set("n", "K", vim.lsp.buf.hover) -- hint help
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename) -- rename
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action) -- list actions
vim.keymap.set("n", "gl", vim.diagnostic.open_float) -- hint error
vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = 1 }) end)
vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = -1}) end)
-- neo-tree
vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", { desc = "Toggle neo-tre" })
vim.keymap.set("n", "<leader>E", ":Neotree focus filesystem left<CR>", { desc = "Focus neo-tree" })
-- neo-test
vim.keymap.set("n", "<leader>tt", function() require("neotest").run.run() end)
vim.keymap.set("n", "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end)
vim.keymap.set("n", "<leader>to", function() require("neotest").output.open() end)
