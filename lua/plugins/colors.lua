return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 1000,

    config = function()
      require("rose-pine").setup({
        variant = "main",
        dark_variant = "main",

        styles = {
          bold = false,
          italic = false,
          transparency = false,
        },
      })

      vim.cmd.colorscheme("rose-pine")

      -- ==========================================
      -- PURE BLACK BACKGROUND
      -- ==========================================

      local black_groups = {
        -- Editor
        "Normal",
        -- "NormalNC",
        -- "NormalFloat",

        -- Line numbers and signs
        "SignColumn",
        "FoldColumn",
        "LineNr",
        "CursorLineNr",
        "CursorLine",
        "EndOfBuffer",

        -- Statusline and tabline
        "StatusLine",
        "StatusLineNC",
        "TabLine",
        "TabLineFill",
        "TabLineSel",

        -- Completion menu
        "Pmenu",
        "PmenuSbar",
        "PmenuThumb",

        -- Window separators
        "WinSeparator",

        -- Neo-tree
        -- "NeoTreeNormal",
        -- "NeoTreeNormalNC",

        -- Oil
        "OilNormal",
      }

      local function set_black_background()
        for _, group in ipairs(black_groups) do
          local hl = vim.api.nvim_get_hl(0, {
            name = group,
            link = false,
          })

          -- Preserve foreground and other highlight attributes
          hl.bg = "#000000"

          vim.api.nvim_set_hl(0, group, hl)
        end
      end

      set_black_background()

      -- ==========================================
      -- REAPPLY AFTER COLORSCHEME CHANGES
      -- ==========================================

      vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup(
          "BlackBackground",
          { clear = true }
        ),
        callback = set_black_background,
      })
    end,
  },
}
