vim.g.mapleader = " "

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.clipboard = "unnamedplus"

-- plugin manager
vim.opt.rtp:prepend("~/.local/share/nvim/lazy/lazy.nvim")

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
vim.keymap.set("n", "<leader>ff", ":Telescope find_files<CR>")
vim.keymap.set("n", "<leader>fg", ":Telescope live_grep<CR>")
-- LSP hotkeys
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "K", vim.lsp.buf.hover)
-- neo-tree
vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", { desc = "Toggle neo-tre" })
vim.keymap.set("n", "<leader>E", ":Neotree focus filesystem left<CR>", { desc = "Focus neo-tree" })


require("lazy").setup({
    -- common functions
    {
        "nvim-lua/plenary.nvim",
    },
    {
        "nvim-tree/nvim-web-devicons"
    },
    -- Mason - package manager
    {
        "williamboman/mason.nvim",
    },
    {
        "williamboman/mason-lspconfig.nvim",
    },
    -- search files + rg
    {
        "nvim-telescope/telescope.nvim"
    },
    -- auto-completion 
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "L3MON4D3/LuaSnip",
            "hrsh7th/cmp-nvim-lsp",
        }
    },
    -- status-bar
    {
        "nvim-lualine/lualine.nvim",
    },
    -- neo-tree
    {
        "nvim-neo-tree/neo-tree.nvim",
        dependencies = {
            "MunifTanjim/nui.nvim",
        },
    },
    -- code tree
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
   },
})

-- Mason ensure plugin list is installed
local mason = require("mason")
mason.setup()

local mason_lspconfig = require("mason-lspconfig")
mason_lspconfig.setup({
    ensure_installed = {
        "gopls",
        "rust_analyzer",
        "lua_ls",
    },
})


-- LSP configuration
vim.lsp.config.gopls = {
    cmd = { "gopls" },
    filetypes = { "go" },
}
vim.lsp.config.rust_analyzer = {
    cmd = { "rust-analyzer" },
    filetypes = { "rust" },
}
vim.lsp.config.lua_ls = {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT",
            },
            diagnostics = {
                globals = { "vim" },
            },
            workspace = {
                -- neovim runtime for autocompletion
                library = vim.api.nvim_get_runtime_file("", true),
                checkThirdParty = false,
            },
            telemetry = {
                enable = false,
            },
            completion = {
                callSnippet = "Replace",
            },
        },
    },
}


vim.lsp.enable("gopls","go")
vim.lsp.enable("rust_analyzer","rust")
vim.lsp.enable("lua_ls", "lua")

local cmp = require("cmp")

cmp.setup({
    mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
    }),
    sources = {
        { name = "nvim_lsp" },
    }
})

-- Status-bar configuration
local lualine = require("lualine")

lualine.setup({
    options = {
        theme = "auto",
    },
    lualine_a = { "mode" },
    sections = {
        lualine_b = { "branch", "diff" },
        lualine_c = { "filename" },
        lualine_x = { "diagnostics" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
    },
})

-- File tree
local neo_tree = require("neo-tree").setup({})

-- Code tree
local treesitter = require("nvim-treesitter")

treesitter.setup({
    ensure_installed = { "go", "rust", "lua" },
    highlight = { enable = true },
    indent = { enable = true },
})

