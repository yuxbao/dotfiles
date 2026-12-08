local directory = (vim.env.KITTY_CONFIG_DIRECTORY or (vim.fn.stdpath 'config' .. '/../kitty')) .. '/'
local variant = vim.o.background == 'light' and 'light' or 'dark'
local palette = {}
for _, filename in ipairs { 'current-theme.conf', variant .. '-theme.auto.conf' } do
  local file = io.open(directory .. filename, 'r')
  if file then
    for line in file:lines() do
      local name, color = line:match('^%s*(%w[%w_]*)%s+(#%x%x%x%x%x%x)%s*$')
      if name then
        palette[name] = color
      end
    end
    file:close()
  end
end

vim.cmd 'highlight clear'
vim.g.colors_name = 'kitty'

local function highlight(group, attrs)
  vim.api.nvim_set_hl(0, group, attrs)
end

local fg, bg = palette.foreground, palette.background
local muted = palette.color4
if variant == 'light' then
  muted = palette.color15
end

highlight('Normal', { fg = fg, bg = vim.env.KITTY_WINDOW_ID and 'NONE' or bg })
highlight('NormalFloat', { fg = fg, bg = palette.color0 })
highlight('WinBar', { fg = fg, bg = palette.color0 })
highlight('WinBarNC', { fg = muted, bg = palette.color0 })
highlight('StatusLine', { link = 'WinBar' })
highlight('StatusLineNC', { link = 'WinBarNC' })
highlight('Visual', { fg = palette.selection_foreground, bg = palette.selection_background })
highlight('CursorLine', { bg = palette.color0 })
highlight('Pmenu', { link = 'NormalFloat' })
highlight('PmenuSel', { link = 'Visual' })
highlight('Search', { fg = bg, bg = palette.color3 })
highlight('IncSearch', { fg = bg, bg = palette.color6 })
highlight('TabLine', { fg = muted, bg = palette.color0 })
highlight('TabLineSel', { fg = fg, bg = palette.selection_background })
highlight('TabLineFill', { link = 'Normal' })

local colors = {
  Comment = muted,
  String = palette.color2,
  Constant = palette.color11,
  Number = palette.color11,
  Identifier = palette.color6,
  Function = palette.color12,
  Statement = palette.color4,
  PreProc = palette.color5,
  Type = palette.color14,
  Special = palette.color3,
  DiagnosticError = palette.color1,
  DiagnosticWarn = palette.color3,
  DiagnosticInfo = palette.color4,
  DiagnosticHint = palette.color6,
  DiagnosticOk = palette.color2,
  Added = palette.color2,
  Changed = palette.color3,
  Removed = palette.color1,
  MiniIconsAzure = palette.color12,
  MiniIconsBlue = palette.color4,
  MiniIconsCyan = palette.color6,
  MiniIconsGreen = palette.color2,
  MiniIconsGrey = fg,
  MiniIconsOrange = palette.color11,
  MiniIconsPurple = palette.color5,
  MiniIconsRed = palette.color1,
  MiniIconsYellow = palette.color3,
}
for group, color in pairs(colors) do
  highlight(group, { fg = color })
end
for index = 0, 15 do
  vim.g['terminal_color_' .. index] = palette['color' .. index]
end
