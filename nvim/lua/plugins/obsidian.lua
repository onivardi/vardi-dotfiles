return {
  "epwalsh/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  lazy = false,
  ft = "markdown",
  -- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
  -- event = {
  --   -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
  --   -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/*.md"
  --   -- refer to `:h file-pattern` for more examples
  --   "BufReadPre path/to/my-vault/*.md",
  --   "BufNewFile path/to/my-vault/*.md",
  -- },
  dependencies = {
    -- Required.
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim", -- Adicione isto aqui
    "hrsh7th/nvim-cmp",

    -- see below for full list of optional dependencies 👇
  },
  opts = {
    workspaces = {
      {
        name = "personal",
        path = "~/Documents/Obsidian",
      },

    },
    daily_notes = {
      folder = "Journal/",
    },
    template = {
      folder = "templates"
    }
    -- see below for full list of options 👇
  },


  config = function(_, opts)
    require("obsidian").setup(opts)

    -- Atalhos rápidos
    vim.keymap.set("n", "ofl", function()
      if require("obsidian").util.cursor_on_markdown_link() then
        return "<cmd>ObsidianFollowLink<cr>"
      else
        return "gf"
      end
    end, { noremap = false, expr = true, desc = "Seguir Link Obsidian" })

    vim.keymap.set("n", "<leader>on", "<cmd>ObsidianNew<cr>", { desc = "Nova Nota Obsidian" })
    vim.keymap.set("n", "<leader>os", "<cmd>ObsidianSearch<cr>", { desc = "Buscar Notas" })
    vim.keymap.set("n", "<leader>od", "<cmd>ObsidianToday<cr>", { desc = "Nova Daily Note" })
    vim.keymap.set("n", "<leader>ot", "<cmd>ObsidianTomorrow<cr>", { desc = "Nova Daily For Tomorrow" })
  end,
}
