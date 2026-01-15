return {
  "NickvanDyke/opencode.nvim",
  dependencies = {
    { "folke/snacks.nvim", opts = { input = {}, picker = {}, terminal = {} } },
  },
  opts = {
    auto_fallback_to_embedded = true,
    provider = {
      enabled = "terminal",
      terminal = {
        connection = {
          port = 5000,
          host = "localhost",
        },
      },
    },
  },
  keys = {
    {
      "<leader>oa",
      function()
        require("opencode").ask("@this: ", { submit = true })
      end,
      desc = "Ask opencode",
      mode = "n",
      silent = true,
    },
    {
      "<leader>of",
      function()
        require("opencode").ask("@this: ", { submit = true })
      end,
      desc = "Ask opencode with selection",
      mode = "v",
      silent = true,
    },
    {
      "<C-.>",
      function()
        require("opencode").toggle()
      end,
      desc = "Toggle opencode",
      mode = { "n", "t" },
      silent = true,
    },
    {
      "<leader>ox",
      function()
        require("opencode").select()
      end,
      desc = "OpenCode actions",
      mode = { "n", "x" },
      silent = true,
    },
    {
      "go",
      function()
        return require("opencode").operator("@this ")
      end,
      desc = "Add range to opencode",
      expr = true,
      mode = { "n", "x" },
      silent = true,
    },
    {
      "goo",
      function()
        return require("opencode").operator("@this ") .. "_"
      end,
      desc = "Add line to opencode",
      expr = true,
      mode = "n",
      silent = true,
    },
    {
      "<leader>ou",
      function()
        require("opencode").command("session.half.page.up")
      end,
      desc = "OpenCode scroll up",
      mode = "n",
      silent = true,
    },
    {
      "<leader>od",
      function()
        require("opencode").command("session.half.page.down")
      end,
      desc = "OpenCode scroll down",
      mode = "n",
      silent = true,
    },
    {
      "<leader>of",
      function()
        require("opencode").ask("@file: ", { submit = true })
      end,
      desc = "Ask opencode about file",
      mode = "n",
      silent = true,
    },
    {
      "<leader>oe",
      function()
        require("opencode").prompt("explain")
      end,
      desc = "Explain code",
      mode = { "n", "v" },
      silent = true,
    },
    {
      "<leader>or",
      function()
        require("opencode").prompt("optimize")
      end,
      desc = "Optimize code",
      mode = { "n", "v" },
      silent = true,
    },
    {
      "<leader>ot",
      function()
        require("opencode").prompt("test")
      end,
      desc = "Add tests",
      mode = { "n", "v" },
      silent = true,
    },
    {
      "<leader>og",
      function()
        require("opencode").prompt("implement")
      end,
      desc = "Generate code",
      mode = { "n", "v" },
      silent = true,
    },
    {
      "<leader>oh",
      function()
        require("opencode").ask("Help with: ", { submit = true })
      end,
      desc = "Get help",
      mode = { "n", "v" },
      silent = true,
    },
    {
      "<leader>ob",
      function()
        require("opencode").prompt("fix")
      end,
      desc = "Fix bugs",
      mode = { "n", "v" },
      silent = true,
    },
    {
      "<leader>oc",
      function()
        require("opencode").prompt("document")
      end,
      desc = "Document code",
      mode = { "n", "v" },
      silent = true,
    },
    {
      "<leader>oi",
      function()
        require("opencode").prompt("diagnostics")
      end,
      desc = "Explain diagnostics",
      mode = "n",
      silent = true,
    },
    {
      "<leader>ov",
      function()
        require("opencode").prompt("diff")
      end,
      desc = "Review git diff",
      mode = "n",
      silent = true,
    },
    {
      "<leader>ow",
      function()
        require("opencode").prompt("review")
      end,
      desc = "Review code",
      mode = { "n", "v" },
      silent = true,
    },
    {
      "<leader>om",
      function()
        require("opencode").ask("generate commit message from @diff with @this: ", { submit = true })
      end,
      desc = "Generate commit message",
      mode = "n",
      silent = true,
    },
  },
  config = function(_, opts)
    vim.g.opencode_opts = opts
    vim.o.autoread = true
  end,
}
