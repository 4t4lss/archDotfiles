---------------------
----- TAB-WIDTH -----
---------------------
vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")

---------------------
----- CLIPBOARD -----
---------------------
vim.opt.clipboard = "unnamedplus"

---------------------
---- LINENUMBERS ----
---------------------
vim.o.number = true
vim.o.relativenumber = false

---------------------
------- THEME -------
---------------------
--vim.cmd("colorscheme onedark_dark")
vim.opt.termguicolors = true

---------------------
---- MULTIPLEXER ----
---------------------
vim.opt.splitright = true
vim.opt.splitbelow = true

---------------------
----- SCROLLOFF -----
---------------------
vim.opt.scrolloff = 10

---------------------
-- PERSISTENT UNDO --
---------------------
vim.opt.undofile=true


---------------------
-- :AUTOCOMPLETION --
---------------------
vim.opt.wildmenu = true
vim.opt.wildoptions = "pum,fuzzy"
vim.opt.wildmode = "longest:full,full"


---------------------
-- SYMBOLS CHANGE  --
---------------------
vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.HINT] = "󰠠 ",
      [vim.diagnostic.severity.INFO] = " ",
    },
  },
})

--misc
vim.o.winborder = "rounded"

vim.opt.completeopt = { "menuone", "noinsert", "noselect" }

vim.keymap.set("i", "<Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-n>" -- Move down the list without inserting
  end
  local col = vim.fn.col(".") - 1
  if col == 0 or vim.fn.getline("."):sub(col, col):match("%s") then
    return "<Tab>" -- Normal indent if at start of line or after space
  end
  -- Use "<C-x><C-o>" for LSP functions/vars, or "<C-n>" for buffer words
  return "<C-x><C-o>"
end, { expr = true })

