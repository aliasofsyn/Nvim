local map = vim.keymap.set

-- ======================
-- Save shortcuts
-- ======================
map('n', '<C-s>', ':w<CR>', { desc = 'Save file' })
map('i', '<C-s>', '<Esc>:w<CR>a', { desc = 'Save file (insert mode)' })

-- ======================
-- Exit back to Normal mode
-- ======================
-- Insert mode → Normal mode
map('i', '<C-e>', '<Esc>', { desc = 'Exit insert mode' })

-- Terminal mode → Normal mode
map('t', '<C-e>', [[<C-\><C-n>]], { desc = 'Exit terminal mode' })
