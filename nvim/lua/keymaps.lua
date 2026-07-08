-- quickly type jk, JK, kj or KJ to escape from insert mode
vim.keymap.set("i", "jk", "<Esc>", {desc = "Exit insert mode"})
vim.keymap.set("i", "kj", "<Esc>", {desc = "Exit insert mode"})
vim.keymap.set("i", "JK", "<Esc>", {desc = "Exit insert mode"})
vim.keymap.set("i", "KJ", "<Esc>", {desc = "Exit insert mode"})

-- fuzzy_finder.lua keymaps

vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>", {desc = "Switch buffers"})  -- Switch buffers

-- sidebar.lua keymap
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Toggle File Explorer" })

-- bufferline.lua:  
vim.keymap.set("n", "H", "<cmd>BufferLineCyclePrev<cr>", {desc = "Previous tab"}) 
vim.keymap.set("n", "L", "<cmd>BufferLineCycleNext<cr>", {desc = "Next tab"}) 
