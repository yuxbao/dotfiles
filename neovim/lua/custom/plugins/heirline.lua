return {
  'rebelot/heirline.nvim',
  event = { 'BufReadPre', 'BufNewFile' },
  dependencies = {
    'linrongbin16/lsp-progress.nvim',
    config = function()
      require 'custom.config.heirline.lspprogress'
    end,
  },
  init = function()
    vim.keymap.set('n', '<leader>tt', function()
      vim.o.showtabline = vim.o.showtabline == 0 and 2 or 0
    end, { desc = 'Toggle tabline' })
  end,
  config = function()
    vim.opt.cmdheight = 0
    local utils = require 'heirline.utils'
    local function colors()
      return {
        kitty_base = utils.get_highlight('Normal').bg or utils.get_highlight('NormalFloat').bg,
        kitty_text = utils.get_highlight('Normal').fg,
        kitty_gray = utils.get_highlight('Comment').fg,
        kitty_surface1 = utils.get_highlight('Comment').fg,
        kitty_surface2 = utils.get_highlight('TabLine').fg,
        kitty_subtext0 = vim.g.terminal_color_4,
        kitty_yellow = vim.g.terminal_color_3,
        kitty_blue = vim.g.terminal_color_4,
        kitty_red = vim.g.terminal_color_1,
        kitty_green = vim.g.terminal_color_2,
        kitty_mauve = vim.g.terminal_color_5,
        kitty_pink = vim.g.terminal_color_11,
        kitty_peach = vim.g.terminal_color_11,
        kitty_maroon = vim.g.terminal_color_1,
        kitty_flamingo = vim.g.terminal_color_1,
        kitty_sky = vim.g.terminal_color_6,
      }
    end
    require('heirline').setup {
      opts = { colors = colors() },
      statusline = require 'custom.config.heirline.statusline',
      tabline = require 'custom.config.heirline.tabline',
      winbar = require 'custom.config.heirline.winbar',
    }
    vim.api.nvim_create_autocmd('ColorScheme', {
      callback = function()
        utils.on_colorscheme(colors())
      end,
    })
  end,
}
