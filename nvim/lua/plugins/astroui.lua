-- AstroUI provides the basis for configuring the AstroNvim User Interface
-- Configuration documentation can be found with `:h astroui`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    -- Noctalia-generated base16 palette (see lua/plugins/base16.lua and
    -- colors/noctalia.lua). No hardcoded highlight overrides: tabline,
    -- winbar and Neo-tree groups now follow the Noctalia palette.
    colorscheme = "noctalia",
    status = {
      colors = function(colors)
        colors.buffer_active_bg = colors.bg
        colors.buffer_visible_bg = colors.bg
        colors.winbar_bg = colors.bg
        colors.winbarnc_bg = colors.bg
        return colors
      end,
    },
    -- Icons can be configured throughout the interface
    icons = {
      -- configure the loading of the lsp in the status line
      LSPLoading1 = "⠋",
      LSPLoading2 = "⠙",
      LSPLoading3 = "⠹",
      LSPLoading4 = "⠸",
      LSPLoading5 = "⠼",
      LSPLoading6 = "⠴",
      LSPLoading7 = "⠦",
      LSPLoading8 = "⠧",
      LSPLoading9 = "⠇",
      LSPLoading10 = "⠏",
    },
  },
}
