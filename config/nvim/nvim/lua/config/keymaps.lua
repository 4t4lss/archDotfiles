---------------------
------ KEYMAPS ------
---------------------

---- CLEARSEARCH ----
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = 'Clear search highlight' })

------ BUFFERS ------
vim.keymap.set('n', '<Tab>', ':bnext<CR>', { silent = true, desc = 'Next buffer' })
vim.keymap.set('n', '<S-Tab>', ':bprevious<CR>', { silent = true, desc = 'Previous buffer' })
vim.keymap.set('n', '<leader>bd', ':bdelete!<CR>', { silent = true, desc = 'Close current buffer' })

----- TERMINAL ------
vim.keymap.set('n', '<leader>t', function()
    vim.cmd('belowright split')
    vim.cmd('resize 15')
    vim.cmd('terminal')
    vim.cmd('startinsert')
end, { silent = true, desc = 'Open bottom terminal split' })
-- Exit terminal mode with Esc
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { silent = true, desc = 'Exit terminal mode' })

---- MULTIPLEXER ----
vim.keymap.set('n', '<A-S-v>', ':vsplit<CR>', { silent = true, desc = 'Split window vertical' })
vim.keymap.set('n', '<A-S-s>', ':split<CR>', { silent = true, desc = 'Split window horizontal' })
--move around panes using alt +hjkl
vim.keymap.set('n', '<A-h>', require('smart-splits').move_cursor_left, { desc = 'Move cursor to left split' })
vim.keymap.set('n', '<A-j>', require('smart-splits').move_cursor_down, { desc = 'Move cursor to lower split' })
vim.keymap.set('n', '<A-k>', require('smart-splits').move_cursor_up, { desc = 'Move cursor to upper split' })
vim.keymap.set('n', '<A-l>', require('smart-splits').move_cursor_right, { desc = 'Move cursor to right split' })
-- Resize splits using alt + Arrow keys
vim.keymap.set('n', '<A-S-Down>', ':resize +2<CR>', { silent = true, desc = 'Decrease window height' })
vim.keymap.set('n', '<A-S-Up>', ':resize -2<CR>', { silent = true, desc = 'Increase window height' })
vim.keymap.set('n', '<A-S-Right>', ':vertical resize +2<CR>', { silent = true, desc = 'Decrease window width' })
vim.keymap.set('n', '<A-S-Left>', ':vertical resize -2<CR>', { silent = true, desc = 'Increase window width' })
-- Close the current split pane
vim.keymap.set('n', '<A-S-q>', ':close<CR>', { desc = 'Close current split' })
--zoom in and out
vim.keymap.set('n', '<A-S-p>', '<cmd>ZoomToggle<cr>', { desc = 'Toggle split zoom' })

----- TELESCOPE -----
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fk', builtin.keymaps, { desc = 'Telescope keymaps (search keybinds)' })

----- NEO TREE ------
vim.keymap.set('n', '<C-t>', ':Neotree filesystem toggle left<CR>', { silent = true, desc = 'Toggle Neo-tree file explorer' })

------- YAZI --------
vim.keymap.set({ 'n', 'v' }, '<leader>y', '<cmd>Yazi<cr>', { desc = 'Open Yazi at current file' })
vim.keymap.set('n', '<leader>cw', '<cmd>Yazi cwd<cr>', { desc = 'Open Yazi in working directory' })
vim.keymap.set('n', '<C-Up>', '<cmd>Yazi toggle<cr>', { desc = 'Resume last Yazi session' })

------ LUASNIP ------
vim.keymap.set({ 'i', 's' }, '<C-l>', function()
    local ls = require('luasnip')
    if ls.expand_or_jumpable() then ls.expand_or_jump() end
end, { silent = true, desc = 'LuaSnip expand or jump forward' })
vim.keymap.set({ 'i', 's' }, '<C-h>', function()
    local ls = require('luasnip')
    if ls.jumpable(-1) then ls.jump(-1) end
end, { silent = true, desc = 'LuaSnip jump backward' })
vim.keymap.set({ 'i', 's' }, '<C-e>', function()
    local ls = require('luasnip')
    if ls.expandable() then ls.expand() end
end, { silent = true, desc = 'LuaSnip expand snippet' })

----- DEBUGGER ------
vim.keymap.set('n', '<F5>', function() require('dap').continue() end, { desc = 'Debug: Start/Continue' })
vim.keymap.set('n', '<F17>', function() require('dap').terminate() end, { desc = 'Debug: Stop (Shift+F5)' })
vim.keymap.set('n', '<F29>', function() require('dap').restart() end, { desc = 'Debug: Restart (Ctrl+F5)' })
vim.keymap.set('n', '<F9>', function() require('dap').toggle_breakpoint() end, { desc = 'Debug: Toggle breakpoint' })
vim.keymap.set('n', '<F10>', function() require('dap').step_over() end, { desc = 'Debug: Step over' })
vim.keymap.set('n', '<F22>', function() require('dap').step_back() end, { desc = 'Debug: Step back (Shift+F10)' })
vim.keymap.set('n', '<F11>', function() require('dap').step_into() end, { desc = 'Debug: Step into' })
vim.keymap.set('n', '<F23>', function() require('dap').step_out() end, { desc = 'Debug: Step out (Shift+F11)' })
vim.keymap.set('n', '<leader>du', function() require('dapui').toggle() end, { desc = 'Debug: Toggle DapUI' })

----- CODE DIAGNOSTICS/ACTIONS ------
vim.keymap.set({ 'n', 'v' }, '<Leader>cd', vim.diagnostic.open_float, { desc = 'Show diagnostic' })
vim.keymap.set('n', '<Leader>ca', vim.lsp.buf.code_action, { desc = 'See available code actions' })
-- lsp help (gr* defaults like grr/grn/gra/gri/grt use Neovim built-ins)
vim.keymap.set('n', 'grr', vim.lsp.buf.references, { desc = 'LSP: Find references' })
vim.keymap.set('n', 'grn', vim.lsp.buf.rename, { desc = 'LSP: Rename symbol' })
vim.keymap.set({ 'n', 'x' }, 'gra', vim.lsp.buf.code_action, { desc = 'LSP: Code action' })
vim.keymap.set('n', 'gri', vim.lsp.buf.implementation, { desc = 'LSP: Go to implementation' })
vim.keymap.set('n', 'grt', vim.lsp.buf.type_definition, { desc = 'LSP: Go to type definition' })
vim.keymap.set('n', 'grx', vim.lsp.codelens.run, { desc = 'LSP: Run codelens' })
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'LSP: Go to Definition' })
vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { desc = 'LSP: Go to Declaration' })
vim.keymap.set('n', '<leader>ih', function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = 'Toggle LSP inlay hints' })
