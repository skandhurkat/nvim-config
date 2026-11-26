return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("tokyonight").setup({ style = "night" })
    vim.cmd.colorscheme("tokyonight")
    -- Keep whitespace markers visible but unobtrusive
    vim.api.nvim_set_hl(0, "Whitespace", { fg = "#3b4261" })
    vim.api.nvim_set_hl(0, "NonText", { fg = "#3b4261" })
  end,
}
