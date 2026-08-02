-- ~/.config/nvim/lua/plugins/dracula.lua
return {
  "dracula/vim",
  name = "dracula",
  config = function()
    vim.cmd.colorscheme("dracula")
  end,
}
