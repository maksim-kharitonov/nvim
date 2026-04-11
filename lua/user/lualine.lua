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
