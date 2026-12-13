---@type LazySpec
return {
  "AstroNvim/astrocore",
  opts = function(_, opts)
    opts.mappings.n["<S-Tab>"] = {
      function() require("astrocore.buffer").nav(-1) end,
      desc = "Previous buffer",
    }
  end,
}
