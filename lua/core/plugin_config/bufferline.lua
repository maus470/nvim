-- Shift + h/l to switch between tabs
vim.keymap.set('n', '<S-h>', ':BufferLineCyclePrev<CR>')
vim.keymap.set('n', '<S-l>', ':BufferLineCycleNext<CR>')

-- Close current buffer/tab
vim.keymap.set('n', '<leader>x', ':bdelete<CR>')
