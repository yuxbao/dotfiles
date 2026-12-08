local CustomFilePathBlock = {
  init = function(self)
    local bufnr = self.bufnr and self.bufnr or 0
    self.filename = vim.api.nvim_buf_get_name(bufnr)
  end,
  {
    condition = function(self)
      return vim.fn.fnamemodify(self.filename, ':.') ~= ''
    end,
    init = function(self)
      local filename = self.filename
      local extension = vim.fn.fnamemodify(filename, ':e')
      self.icon, self.icon_color = require('nvim-web-devicons').get_icon_color(filename, extension, { default = true })
    end,
    provider = function(self)
      return self.icon and (self.icon .. ' ')
    end,
    hl = function(self)
      return { fg = self.icon_color }
    end,
  },

  {
    provider = function(self)
      local filename = self.filename
      filename = filename == '' and '[No Name]' or vim.fn.fnamemodify(filename, ':t')
      return filename
    end,
    hl = function(self)
      return {
        fg = 'kitty_text',
        bold = true,
      }
    end,
  },
}

return {
  CustomFilePathBlock,
}
