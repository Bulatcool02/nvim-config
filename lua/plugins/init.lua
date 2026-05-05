return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- автоустановка LSP-серверов через mason
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "jdtls",  -- Java
        "ts_ls",  -- JS / TS
        "vuels",  -- Vue
        "pyright",
        "gopls",
        "html",
        "cssls",
      },
    },
  },

  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
        "jdtls",
        "ts_ls",
        "vuels",
        "pyright",
        "gopls",
        "html",
        "cssls",
      },
      automatic_installation = true,
    },
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        -- базовые
        "vim",
        "lua",
        "vimdoc",

        -- web
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "vue",

        -- backend
        "go",
        "python",
        "java",
      },
    },
  },
    -- плавная анимация курсора при движении
  {
    "sphamba/smear-cursor.nvim",
    event = "VeryLazy",
    opts = {
      stiffness = 0.8,
      trailing_stiffness = 0.5,
      trailing_exponent = 0.1,
      gamma = 1,
      max_length = 25,
      time_interval = 17,
    },
  },

  -- анимация скролла, окон и курсора
   {
    "echasnovski/mini.animate",
    version = "*",
    event = "VeryLazy",
    config = function()
      local animate = require "mini.animate"
      animate.setup {
        cursor = { timing = animate.gen_timing.exponential { duration = 120, unit = "total" } },
        scroll = { timing = animate.gen_timing.exponential { duration = 150, unit = "total" } },
        resize = { timing = animate.gen_timing.exponential { duration = 100, unit = "total" } },
        open   = { timing = animate.gen_timing.exponential { duration = 100, unit = "total" } },
        close  = { timing = animate.gen_timing.exponential { duration = 100, unit = "total" } },
      }
    end,
  },
   -- git интеграция
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G" },
    keys = {
      { "<leader>gs", "<cmd>Git<cr>",          desc = "Git Status" },
      { "<leader>gc", "<cmd>Git commit<cr>",   desc = "Git Commit" },
      { "<leader>gp", "<cmd>Git push<cr>",     desc = "Git Push" },
      { "<leader>gl", "<cmd>Git pull<cr>",     desc = "Git Pull" },
      { "<leader>gd", "<cmd>Git diff<cr>",     desc = "Git Diff" },
      { "<leader>gb", "<cmd>Git blame<cr>",    desc = "Git Blame" },
      { "<leader>go", "<cmd>Git log<cr>",      desc = "Git Log" },
    },
  },
}
