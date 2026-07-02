return {
  "Vonr/align.nvim",
  branch = "v2",
  lazy = true,
  init = function()
    local NS = { noremap = true, silent = true }

    -- Visual: align selection to 1 char (you type the char after)
    vim.keymap.set("x", "aa", function() require("align").align_to_char { length = 1 } end, NS)

    -- Visual: align to 2 chars with preview
    vim.keymap.set("x", "ad", function() require("align").align_to_char { preview = true, length = 2 } end, NS)

    -- Visual: align to a literal string with preview
    vim.keymap.set("x", "aw", function() require("align").align_to_string { preview = true, regex = false } end, NS)

    -- Visual: align to a Vim regex with preview
    vim.keymap.set("x", "ar", function() require("align").align_to_string { preview = true, regex = true } end, NS)

    -- Normal: gaw + motion, align to string with preview (e.g. gawip)
    vim.keymap.set("n", "gaw", function()
      local a = require "align"
      a.operator(a.align_to_string, { regex = false, preview = true })
    end, NS)

    -- Normal: gaa + motion, align to 1 char (e.g. gaaip)
    vim.keymap.set("n", "gaa", function()
      local a = require "align"
      a.operator(a.align_to_char)
    end, NS)
  end,
}
