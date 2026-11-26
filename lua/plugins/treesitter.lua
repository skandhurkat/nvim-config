return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master", -- stable branch; only needs gcc (main rewrite needs tree-sitter CLI)
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = {
        "c", "cpp", "python", "rust", "markdown", "markdown_inline",
        "lua", "vim", "vimdoc", "bash", "json", "toml", "yaml", "cmake",
      },
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
