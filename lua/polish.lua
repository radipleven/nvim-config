vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local arg = vim.fn.argv(0) --[[@as string]]
    if arg and arg ~= "" then
      local stat = vim.uv.fs_stat(arg)
      if stat and stat.type == "directory" then
        vim.cmd("Neotree show dir=" .. vim.fn.fnameescape(arg))
      else
        local dir = vim.fn.fnamemodify(arg, ":p:h")
        vim.cmd("Neotree show dir=" .. vim.fn.fnameescape(dir))
      end
    else
      vim.cmd "Neotree show"
    end
  end,
})

