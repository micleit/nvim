return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    win = {
      border = "rounded",
      title = true,
      title_pos = "center",
      zindex = 1000,
      no_overlap = false,
    },
  },
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)

    -- Reposition WhichKey window when it opens
    vim.api.nvim_create_autocmd("User", {
      pattern = "WhichKeyOpened",
      callback = function()
        vim.schedule(function()
          local screen_w = vim.o.columns
          local screen_h = vim.o.lines

          -- Find WhichKey’s floating window (zindex = 1000)
          for _, win in ipairs(vim.api.nvim_list_wins()) do
            local cfg = vim.api.nvim_win_get_config(win)
            if cfg.relative == "editor" and cfg.zindex == 1000 then
              local width = vim.api.nvim_win_get_width(win)
              local height = vim.api.nvim_win_get_height(win)

              vim.api.nvim_win_set_config(win, {
                relative = "editor",
                col = screen_w - width - 2, -- move to right edge
                row = math.floor((screen_h - height) / 2), -- center vertically
              })
            end
          end
        end)
      end,
    })
  end,
}

