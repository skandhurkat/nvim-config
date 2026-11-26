-- Bootstrap lazy.nvim and load every spec in lua/plugins/
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
  if vim.v.shell_error ~= 0 then
    error("Failed to clone lazy.nvim:\n" .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = { { import = "plugins" } },
  -- Periodically check for plugin updates in the background.
  -- Count shows in the statusline (see plugins/ui.lua); run :Lazy update to apply.
  checker = { enabled = true, notify = false, frequency = 3600 * 24 },
  change_detection = { notify = false },
  ui = { icons = vim.empty_dict() }, -- plain-text icons, no Nerd Font needed
  install = { colorscheme = { "tokyonight" } },
})
