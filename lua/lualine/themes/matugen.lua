local p = _G.matugen_palette
  or {
    bg = "#1a1110",
    surface_low = "#231918",
    surface_high = "#322826",
    fg = "#f1dedc",
    fg_muted = "#d8c2bf",
    outline = "#a08c8a",
    primary = "#ffb4ab",
    on_primary = "#561e19",
    green = "#bece7f",
    purple = "#f4b2e3",
    red = "#ffb3b0",
    yellow = "#faba72",
    teal = "#87d1eb",
  }

local transparent = "NONE"

local function section_theme(accent_bg, accent_fg)
  return {
    a = { bg = accent_bg, fg = accent_fg, gui = "bold" },
    b = { bg = p.surface_high, fg = p.fg },
    c = { bg = transparent, fg = p.fg_muted },
  }
end

return {
  normal = section_theme(p.primary, p.on_primary or p.bg),
  insert = section_theme(p.green, p.bg),
  visual = section_theme(p.purple, p.bg),
  replace = section_theme(p.red, p.bg),
  command = section_theme(p.yellow, p.bg),
  terminal = section_theme(p.teal, p.bg),
  inactive = {
    a = { bg = transparent, fg = p.outline, gui = "bold" },
    b = { bg = transparent, fg = p.outline },
    c = { bg = transparent, fg = p.outline },
  },
}
