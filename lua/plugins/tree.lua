-- File browser that opens at the git root (NERDTreeVCS-style)
local function git_root(path)
  local out = vim.fn.systemlist({ "git", "-C", path, "rev-parse", "--show-toplevel" })
  if vim.v.shell_error ~= 0 or not out[1] then return nil end
  return out[1]
end

local function open_tree_at_git_root()
  local api = require("nvim-tree.api")
  local buf = vim.api.nvim_buf_get_name(0)
  local dir = (buf ~= "" and vim.fs.dirname(buf)) or vim.uv.cwd()
  if vim.fn.isdirectory(dir) == 0 then dir = vim.uv.cwd() end
  api.tree.open({ path = git_root(dir) or dir, find_file = buf ~= "" })
end

local function toggle_tree()
  local api = require("nvim-tree.api")
  if api.tree.is_visible() then api.tree.close() else open_tree_at_git_root() end
end

return {
  "nvim-tree/nvim-tree.lua",
  lazy = false,
  keys = {
    { "<leader>e", toggle_tree, desc = "Toggle file tree (git root)" },
    { "<leader>E", "<cmd>NvimTreeFindFile<cr>", desc = "Reveal current file in tree" },
  },
  config = function()
    require("nvim-tree").setup({
      view = { width = 34 },
      renderer = {
        highlight_git = "name", -- colour names instead of glyph icons
        icons = { show = { file = false, folder = false, folder_arrow = false, git = false } },
      },
      filters = { dotfiles = false },
      git = { enable = true, ignore = false },
      update_focused_file = { enable = true },
    })

    -- Auto-open at git root on startup (skipped when launching on a directory).
    -- Delete this autocmd if you'd rather open it manually with <leader>e.
    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function(data)
        if vim.fn.isdirectory(data.file) == 1 then return end
        open_tree_at_git_root()
        vim.cmd("wincmd p") -- keep focus in the editing window
      end,
    })
  end,
}
