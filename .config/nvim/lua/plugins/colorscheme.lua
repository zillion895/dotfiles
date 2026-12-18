return {
  -- Kanagawa
  -- variants: wave (default), dragon, lotus
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      theme = "wave",
    },
  },

  -- Everforest (default)
  -- everforest options need to be set before the colorscheme loads
  {
    "sainnhe/everforest",
    lazy = false,
    priority = 1000,
    init = function()
      vim.g.everforest_background = "hard" -- "hard", "medium" or "soft"
      vim.g.everforest_enable_italic = true
      vim.g.everforest_better_performance = 1

      -- Start from the "hard" palette, then pull every background shade down
      -- another ~10 points per channel so the editor is darker still.
      vim.g.everforest_colors_override = {
        bg_dim = { "#14191c", "233" },
        bg0 = { "#1d2429", "235" },
        bg1 = { "#242e32", "236" },
        bg2 = { "#2d373b", "237" },
        bg3 = { "#374146", "238" },
        bg4 = { "#3f474c", "239" },
        bg5 = { "#45514e", "240" },
        bg_visual = { "#422d39", "52" },
        bg_red = { "#3f3136", "52" },
        bg_yellow = { "#3b3a32", "136" },
        bg_green = { "#323e37", "22" },
        bg_blue = { "#2e414b", "17" },
        bg_purple = { "#3c353e", "54" },
      }
    end,
  },

  -- Catppuccin
  -- flavours: latte (light), frappe, macchiato, mocha
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = { flavour = "mocha" },
  },

  -- Gruvbox
  -- contrast: "hard", "medium", "soft"
  {
    "ellisonleao/gruvbox.nvim",
    opts = { contrast = "medium" },
  },

  -- Gruvbox Material (same author as everforest, muted earthy palette)
  {
    "sainnhe/gruvbox-material",
    init = function()
      vim.g.gruvbox_material_background = "medium" -- "hard", "medium" or "soft"
      vim.g.gruvbox_material_enable_italic = true
      vim.g.gruvbox_material_better_performance = 1
    end,
  },

  -- Rose Pine
  -- variants: rose-pine (main), rose-pine-moon, rose-pine-dawn
  {
    "rose-pine/neovim",
    name = "rose-pine",
    opts = { variant = "main" },
  },

  -- Nightfox
  -- use :colorscheme nightfox / carbonfox / duskfox / nordfox / terafox / dayfox / dawnfox
  {
    "EdenEast/nightfox.nvim",
    opts = {},
  },

  -- OneDark
  -- styles: dark, darker, cool, deep, warm, warmer
  {
    "navarasu/onedark.nvim",
    opts = { style = "warm" },
  },

  -- Hacker: Matrix green on black
  -- try it with :colorscheme matrix
  {
    "iruzo/matrix-nvim",
    init = function()
      vim.g.matrix_contrast = true
      vim.g.matrix_italic = false
    end,
  },

  -- Neo Genesis Evangelion: Eva-01 purple, acid green, orange
  {
    "xero/evangelion.nvim",
    opts = { transparent = false },
  },

  -- Cyberdream: neon cyberpunk (Blade Runner / Akira city)
  {
    "scottmckendry/cyberdream.nvim",
    opts = { variant = "default" },
  },

  -- Synthwave '84: pink/cyan glow on deep purple
  {
    "samharju/synthweave.nvim",
  },

  -- Neofusion: retro-futuristic blues and teals, with a wider syntax palette
  {
    "diegoulloao/neofusion.nvim",
    opts = {
      overrides = {
        -- spread the syntax colors beyond the default orange/blue
        String = { fg = "#c7a5ff" },
        PreProc = { fg = "#c7a5ff" },
        Include = { fg = "#c7a5ff" },
        Define = { fg = "#c7a5ff" },
        Macro = { fg = "#c7a5ff" },
        PreCondit = { fg = "#c7a5ff" },
        Underlined = { fg = "#c7a5ff" },
        Number = { fg = "#ec30ac" },
        Float = { fg = "#ec30ac" },
        Boolean = { fg = "#ec30ac" },
        Character = { fg = "#ec30ac" },
        Constant = { fg = "#fa7a61" },
        Type = { fg = "#ff9f1c" },
        Typedef = { fg = "#ff9f1c" },
        Structure = { fg = "#ff9f1c" },
        Operator = { fg = "#fc9487" },
        Delimiter = { fg = "#008da3" },
        Tag = { fg = "#fc9487" },
        Label = { fg = "#fa7a61" },
        Special = { fg = "#fa7a61" },
        SpecialChar = { fg = "#ec30ac" },
        ["@property"] = { fg = "#c7a5ff" },
        ["@field"] = { fg = "#c7a5ff" },
        ["@variable.member"] = { fg = "#c7a5ff" },
        ["@namespace"] = { fg = "#c7a5ff" },
        ["@tag"] = { fg = "#fc9487" },
        ["@tag.attribute"] = { fg = "#c7a5ff" },
        ["@punctuation"] = { fg = "#008da3" },
        ["@punctuation.bracket"] = { fg = "#008da3" },
        ["@punctuation.delimiter"] = { fg = "#008da3" },
        ["@punctuation.special"] = { fg = "#fa7a61" },
      },
    },
  },

  -- Tell LazyVim which colorscheme to use on startup.
  -- Switch at runtime with <leader>uC.
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "everforest",
    },
  },

  -- Hide Neovim's bundled colorschemes (habamax, desert, elflord, ...) and all
  -- light variants from the <leader>uC picker. Dark plugin themes stay listed.
  {
    "snacks.nvim",
    keys = {
      {
        "<leader>uC",
        function()
          -- light variants that don't follow a "-<variant>" naming scheme
          local light = {
            ["catppuccin-latte"] = true,
            ["cyberdream-light"] = true,
            ["dawnfox"] = true,
            ["dayfox"] = true,
            ["kanagawa-lotus"] = true,
            ["rose-pine-dawn"] = true,
            ["tokyonight-day"] = true,
          }
          local light_suffix = { light = true, day = true, dawn = true, lotus = true, latte = true }

          local function is_light(name)
            if light[name] then
              return true
            end
            local suffix = name:match("%-(%w+)$")
            return suffix ~= nil and light_suffix[suffix] == true
          end

          local function colorschemes()
            local runtime = vim.fs.normalize(vim.env.VIMRUNTIME)
            return vim.tbl_filter(function(item)
              return not vim.startswith(vim.fs.normalize(item.file), runtime .. "/")
                and not is_light(item.text)
            end, require("snacks.picker.source.vim").colorschemes())
          end

          Snacks.picker.colorschemes({ finder = colorschemes })
        end,
        desc = "Colorschemes",
      },
    },
  },
}
