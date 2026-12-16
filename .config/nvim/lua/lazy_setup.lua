require("lazy").setup({
  { "AstroNvim/AstroNvim", version = "^7", import = "astronvim.plugins", },
  { import = "community" },
  { import = "plugins" },
} --[[@as LazySpec]], {
  performance = { rtp = { disabled_plugins = { "gzip", "netrwPlugin", "tarPlugin", "tohtml", }, },
  },
} --[[@as LazyConfig]])
