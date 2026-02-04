return {
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    -- stylua: ignore
    keys = {
      -- Jump using Flash on <leader>ff
      { "<leader>ff", mode = { "n", "x", "o" }, function() require("flash").jump() end,       desc = "Flash Jump" },

      -- Treesitter jump
      { "S",          mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },

      -- Remote Flash (operator-pending)
      { "r",          mode = "o",               function() require("flash").remote() end,     desc = "Remote Flash" },

      -- Toggle Flash Search in command-line mode
      { "<c-s>",      mode = { "c" },           function() require("flash").toggle() end,     desc = "Toggle Flash Search" },
    },
  },
}
