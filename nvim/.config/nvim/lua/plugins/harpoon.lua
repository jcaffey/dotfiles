return {
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    -- Loaded on first require("harpoon") from the mappings in lua/mappings.lua
    config = function()
      require("harpoon"):setup {
        settings = {
          -- write menu edits (e.g. lines removed with dd) back to the list when the menu closes
          save_on_toggle = true,
          sync_on_ui_close = true,
        },
      }
    end,
  },
}
