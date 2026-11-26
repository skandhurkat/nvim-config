local au = vim.api.nvim_create_autocmd

au("FileType", {
  pattern = { "c", "cpp", "lua", "yaml", "json", "markdown" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end,
})

au("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.spell = true
  end,
})

au("TextYankPost", { callback = function() vim.hl.on_yank() end })
