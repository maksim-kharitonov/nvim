-- File tree
require("neo-tree").setup({})

-- Code tree
local treesitter = require("nvim-treesitter")

treesitter.setup({
    ensure_installed = { "go", "rust", "lua" },
    highlight = { enable = true },
    indent = { enable = true },
})

