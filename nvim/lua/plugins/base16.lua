-- Noctalia-managed Neovim theme (community template: neovim)
-- ~/.config/nvim/lua/matugen.lua is generated from your Noctalia palette.
-- Do not edit matugen.lua by hand, it gets overwritten on theme change.
-- AstroUI loads it via `colors/noctalia.lua` (`colorscheme = "noctalia"` in
-- lua/plugins/astroui.lua); this spec makes sure base16-nvim is installed and
-- the palette (plus its SIGUSR1 live-reload handler) is active at startup.
return {
  {
    "RRethy/base16-nvim",
    lazy = false,
    priority = 1000,
    config = function()
      -- Go through :colorscheme so g:colors_name, 'background' and the
      -- ColorScheme event are handled (see colors/noctalia.lua); calling
      -- matugen.setup() directly would skip all three. Requiring matugen
      -- there also registers Noctalia's SIGUSR1 reload handler.
      pcall(vim.cmd.colorscheme, "noctalia")

      -- Noctalia sends SIGUSR1 after re-rendering matugen.lua; its handler
      -- only re-runs matugen.setup(). Re-apply via :colorscheme shortly
      -- after so ColorScheme fires and the statusline/tabline refresh.
      local signal = vim.uv.new_signal()
      signal:start("sigusr1", function()
        vim.schedule(function()
          vim.defer_fn(function()
            if vim.g.colors_name == "noctalia" then vim.cmd.colorscheme("noctalia") end
          end, 50)
        end)
      end)
    end,
  },
}
