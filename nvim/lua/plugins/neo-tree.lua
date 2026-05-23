return {
  "nvim-neo-tree/neo-tree.nvim",
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-neo-tree/neo-tree.nvim",
    "MunifTanjim/nui.nvim",
  },
  cmd = "Neotree",
  init = function()
    if vim.fn.argc(-1) == 1 then
      local stat = vim.uv.fs_stat(vim.fn.argv(0))
      if stat and stat.type == "directory" then
        require("neo-tree")
      end
    end
  end,
  keys = {
    { "\\", "<cmd>Neotree toggle<cr>", desc = "Toggle File Explorer" },
  },
  opts = {
    filesystem = {
        filtered_items = {
            visible = true,
            hide_dotfiles = false,
            hide_gitignored = false
        },
      follow_current_file = { enabled = true },
      hijack_netrw_behavior = "open_current",
    },
  },
}
