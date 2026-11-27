return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>f",
      function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
      mode = { "n", "v" },
      desc = "Format buffer / selection",
    },
  },
  opts = {
    formatters_by_ft = {
      c = { "clang-format" },
      cpp = { "clang-format" },
      python = { "ruff_organize_imports", "ruff_format" },
      rust = { "rustfmt" },
      markdown = { "prettier" },
    },

    formatters = {
      -- Uses the project's .clang-format if present, otherwise falls back to Google style
      ["clang-format"] = { prepend_args = { "--fallback-style=Google" } },
    },

    -- Format on save; toggle with :FormatDisable / :FormatEnable
    format_on_save = function(bufnr)
      if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
        return
      end
      return { timeout_ms = 1000, lsp_format = "fallback" }
    end,
  },

  init = function()
    -- Muscle-memory equivalent of vim-codefmt's :FormatCode (works with a range too)
    vim.api.nvim_create_user_command("FormatCode", function(args)
      local range
      if args.count ~= -1 then
        local last = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
        range = { start = { args.line1, 0 }, ["end"] = { args.line2, last:len() } }
      end
      require("conform").format({ async = true, lsp_format = "fallback", range = range })
    end, { range = true })

    vim.api.nvim_create_user_command("FormatDisable", function(args)
      if args.bang then
        vim.b.disable_autoformat = true  -- :FormatDisable! = this buffer only
      else
        vim.g.disable_autoformat = true
      end
    end, { bang = true })

    vim.api.nvim_create_user_command("FormatEnable", function()
      vim.b.disable_autoformat = false
      vim.g.disable_autoformat = false
    end, {})
  end,
}