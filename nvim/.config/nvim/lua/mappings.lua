require "nvchad.mappings"

-- add yours here
vim.cmd("command! W w")

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "Open Lazygit" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- Harpoon (overrides NvChad's <leader>h horizontal terminal)
-- In the menu: j/k to move, dd to remove, <CR> to open, q/<Esc> to close and save
map("n", "<leader>h", function()
  local harpoon = require "harpoon"
  harpoon.ui:toggle_quick_menu(harpoon:list(), { border = "rounded", title_pos = "center" })
end, { desc = "Harpoon toggle menu" })
map("n", "<leader>ha", function()
  require("harpoon"):list():add()
end, { desc = "Harpoon add file" })
