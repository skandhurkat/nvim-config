return {
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      local status = require("lazy.status")
      require("lualine").setup({
        options = {
          icons_enabled = false,
          theme = "tokyonight",
          component_separators = { left = "|", right = "|" },
          section_separators = { left = "", right = "" },
        },
        sections = {
          lualine_x = {
            -- Shows "N updates" when lazy.nvim's checker finds plugin updates
            { status.updates, cond = status.has_updates },
            "encoding", "fileformat", "filetype",
          },
        },
      })
    end,
  },
  { "lewis6991/gitsigns.nvim", opts = {} },
  { "folke/which-key.nvim", event = "VeryLazy", opts = {} },
}
