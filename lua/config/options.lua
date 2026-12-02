local o = vim.opt

o.termguicolors = true
o.number = true
o.relativenumber = false
o.cursorline = true
o.signcolumn = "yes"
o.scrolloff = 8
o.mouse = "a"
o.ignorecase = true
o.smartcase = true
o.splitright = true
o.splitbelow = true
o.spell = true
o.spelllang = "en_gb"
o.undofile = true
o.updatetime = 250
o.timeoutlen = 400
o.completeopt = { "menu", "menuone", "noselect" }
o.wrap = false

-- Indentation: 4 spaces default (per-filetype overrides in autocmds.lua)
o.expandtab = true
o.shiftwidth = 4
o.tabstop = 4
o.softtabstop = 4
o.smartindent = true

-- Whitespace visibility. Pure ASCII so nothing renders as a box in WSL.
-- If your font handles them, try: tab = "» ", space = "·", trail = "•"
o.list = true
o.listchars = {
  tab = "-→-",
  space = "·",
  trail = "•",
  extends = ">",
  precedes = "<",
  nbsp = " ",
}

-- WSL2: share the clipboard with Windows (no extra tools needed)
if vim.fn.has("wsl") == 1 then
  local paste = 'powershell.exe -NoLogo -NoProfile -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))'
  vim.g.clipboard = {
    name = "WslClipboard",
    copy = { ["+"] = "clip.exe", ["*"] = "clip.exe" },
    paste = { ["+"] = paste, ["*"] = paste },
    cache_enabled = 0,
  }
end
o.clipboard = "unnamedplus"
