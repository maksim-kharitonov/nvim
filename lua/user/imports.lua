-- plugin manager
vim.opt.rtp:prepend("~/.local/share/nvim/lazy/lazy.nvim")

-- lazy imports
require("lazy").setup({
    -- common 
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
        "nvim-telescope/telescope.nvim",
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
   -- LLM
   {
       "robitx/gp.nvim",
   },
   -- neotest
   {
       "nvim-neotest/neotest",
       dependencies = {
           "nvim-neotest/nvim-nio",
           "nvim-neotest/neotest-go",
           "nvim-lua/plenary.nvim",
           "nvim-treesitter/nvim-treesitter",
       }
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
        "pyright",
        "ruff", -- python linter
    },
})
