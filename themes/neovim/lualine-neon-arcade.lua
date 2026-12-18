-- Neon Arcade lualine theme
-- Install to: ~/.config/nvim/lua/lualine/themes/neon-arcade.lua
-- LazyVim's lualine uses options.theme = "auto", so it picks this file up
-- automatically once g:colors_name == "neon-arcade".

local function section(fg, bg, bold)
  return { fg = fg, bg = bg, gui = bold and "bold" or nil }
end

local bg = "#100a20"
local chrome = "#150e2b"
local surface = "#1b1236"
local hover = "#2a1d52"
local border = "#2e2159"
local fg = "#ece7ff"
local muted = "#8076ab"
local accent = "#ff5cc8"
local cyan = "#4bf0e6"
local mint = "#5df2a0"
local yellow = "#ffd866"
local purple = "#d57bff"
local red = "#ff6188"

return {
  normal = {
    a = section(bg, accent, true),
    b = section(fg, hover),
    c = section(fg, surface),
    x = section(fg, surface),
    y = section(fg, hover),
    z = section(bg, cyan, true),
  },
  insert = {
    a = section(bg, cyan, true),
    b = section(fg, hover),
    c = section(fg, surface),
    x = section(fg, surface),
    y = section(fg, hover),
    z = section(bg, mint, true),
  },
  visual = {
    a = section(bg, purple, true),
    b = section(fg, hover),
    c = section(fg, surface),
    x = section(fg, surface),
    y = section(fg, hover),
    z = section(bg, purple, true),
  },
  replace = {
    a = section(bg, red, true),
    b = section(fg, hover),
    c = section(fg, surface),
    x = section(fg, surface),
    y = section(fg, hover),
    z = section(bg, red, true),
  },
  command = {
    a = section(bg, yellow, true),
    b = section(fg, hover),
    c = section(fg, surface),
    x = section(fg, surface),
    y = section(fg, hover),
    z = section(bg, yellow, true),
  },
  terminal = {
    a = section(bg, mint, true),
    b = section(fg, hover),
    c = section(fg, surface),
    x = section(fg, surface),
    y = section(fg, hover),
    z = section(bg, mint, true),
  },
  inactive = {
    a = section(muted, chrome, true),
    b = section(muted, chrome),
    c = section(muted, "#0b0718"),
    x = section(muted, "#0b0718"),
    y = section(muted, chrome),
    z = section(bg, border, true),
  },
}
