return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
  },

  {
    "neovim/nvim-lspconfig",
    lazy = false,
  },

  {
    "HakonHarnes/img-clip.nvim",
    event = "VeryLazy",
    keys = {
      { "<leader>ip", "<cmd>PasteImage<cr>", desc = "Paste image as markdown link" },
    },
    opts = {
      default = {
        embed_image_as_base64 = false, -- keep raw md clean: real file + ![](path)
        prompt_for_file_name = false,
        dir_path = "assets",           -- save to ./assets relative to the .md file
        use_absolute_path = false,     -- use relative paths so notes stay portable
      },
    },
  },

  -- ─── Inline image rendering  ───
  {
    "3rd/image.nvim",
    event = "VeryLazy",
    opts = {
      backend = "kitty", -- Ghostty, Kitty, WezTerm
      integrations = {
        markdown = {
          enabled = true,
          only_render_image_at_cursor = false, -- render every image visible on screen
          filetypes = { "markdown", "vimwiki" },
        },
      },
      max_width_window_percentage = 60,
      max_height_window_percentage = 50,
    },
  },

  {
    "nvim-telescope/telescope.nvim",
    branch = "master",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope",
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
      { "<leader>fo", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
    },
    opts = {},
  },

  {
    "lervag/vimtex",
    lazy = false,
    init = function()
      vim.g.vimtex_view_method = "skim"
      vim.g.vimtex_view_skim_sync = 1
      vim.g.vimtex_view_skim_activate = 0
      vim.g.vimtex_compiler_method = "latexmk"
      vim.g.vimtex_compiler_latexmk = {
        callback = 1,
        continuous = 1,
        executable = "latexmk",
      }
    end,
  }

}
