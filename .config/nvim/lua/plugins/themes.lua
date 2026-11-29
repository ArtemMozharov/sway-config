local function read_theme()
  local config = vim.env.XDG_CONFIG_HOME or (vim.env.HOME .. "/.config")
  local file = io.open(config .. "/theme/current-theme", "r")
  if not file then
    return "tokyo"
  end
  local theme = file:read("*l")
  file:close()
  return theme or "tokyo"
end

local function apply_theme()
  local theme = read_theme()
  if theme == "everforest-dark" or theme == "everforest-light" then
    vim.o.background = theme == "everforest-light" and "light" or "dark"
    vim.g.everforest_background = "medium"
    vim.cmd.colorscheme("everforest")
  elseif theme == "gruvbox-dark" or theme == "gruvbox-light" then
    vim.o.background = theme == "gruvbox-light" and "light" or "dark"
    vim.g.gruvbox_material_background = "medium"
    vim.cmd.colorscheme("gruvbox-material")
  else
    vim.o.background = "dark"
    vim.cmd.colorscheme("tokyonight-night")
  end
end

return {
  { "folke/tokyonight.nvim", lazy = false, priority = 1000 },
  { "sainnhe/everforest", lazy = false, priority = 1000 },
  { "sainnhe/gruvbox-material", lazy = false, priority = 1000 },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "tokyonight-night" },
    config = function()
      vim.api.nvim_create_autocmd({ "VimEnter", "FocusGained" }, {
        group = vim.api.nvim_create_augroup("desktop_theme_sync", { clear = true }),
        callback = function()
          pcall(apply_theme)
        end,
      })
      vim.schedule(function()
        pcall(apply_theme)
      end)
    end,
  },
}
