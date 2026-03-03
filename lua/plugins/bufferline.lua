-- Bufferline: shows open buffers as tabs at the top of the screen
-- Plugin source: https://github.com/akinsho/bufferline.nvim

return {
  "akinsho/bufferline.nvim",

  -- This plugin needs a nerd font for icons (optional, works without too)
  dependencies = { "nvim-tree/nvim-web-devicons" },

  -- Load as soon as a file is opened (not on first keypress)
  -- "BufReadPost" fires when a file is read, "BufNewFile" when creating a new one
  event = { "BufReadPost", "BufNewFile" },

  -- `opts` is a shorthand: lazy.nvim will call require("bufferline").setup(opts)
  -- for you. You don't need a `config = function() ... end` for simple cases.
  opts = {
    options = {
      -- Use built-in LSP for diagnostics indicators in the tab bar
      diagnostics = "nvim_lsp",

      -- Show buffer numbers so Alt+N makes sense visually
      numbers = "ordinal",

      -- What happens when you close a buffer
      close_command = "bdelete! %d",

      -- Show the X on each tab, but not a global close icon
      show_buffer_close_icons = false,
      show_close_icon = false,
    },
  },

  -- Keybindings
  -- `keys` is a lazy.nvim feature: these keymaps are registered and the
  -- plugin is lazy-loaded when any of them are pressed for the first time.
  -- The format is: { "key", action, desc = "description" }
  keys = {
    -- Alt+1 through Alt+9 to jump to buffer by visible position
    -- `go_to(N, true)` means: go to the Nth *visible* buffer (not buffer ID)
    { "<A-1>", function() require("bufferline").go_to(1, true) end, desc = "Go to buffer 1" },
    { "<A-2>", function() require("bufferline").go_to(2, true) end, desc = "Go to buffer 2" },
    { "<A-3>", function() require("bufferline").go_to(3, true) end, desc = "Go to buffer 3" },
    { "<A-4>", function() require("bufferline").go_to(4, true) end, desc = "Go to buffer 4" },
    { "<A-5>", function() require("bufferline").go_to(5, true) end, desc = "Go to buffer 5" },
    { "<A-6>", function() require("bufferline").go_to(6, true) end, desc = "Go to buffer 6" },
    { "<A-7>", function() require("bufferline").go_to(7, true) end, desc = "Go to buffer 7" },
    { "<A-8>", function() require("bufferline").go_to(8, true) end, desc = "Go to buffer 8" },
    { "<A-9>", function() require("bufferline").go_to(9, true) end, desc = "Go to buffer 9" },

    -- Shift+H / Shift+L to cycle left/right (like browser Ctrl+Tab)
    { "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous buffer" },
    { "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },

  },
}
