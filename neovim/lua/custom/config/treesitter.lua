if vim.fn.has 'nvim-0.12' == 1 then
  local injections = vim.fn.readfile(vim.env.VIMRUNTIME .. '/queries/markdown/injections.scm')
  vim.treesitter.query.set('markdown', 'injections', table.concat(injections, '\n'))
end

---@diagnostic disable-next-line: missing-fields
require('nvim-treesitter.configs').setup {
  ensure_installed = {
    'bash',
    'python',
    'cpp',
    'diff',
    'html',
    'xml',
    'lua',
    'luadoc',
    'markdown',
    'markdown_inline',
    'query',
    'vim',
    'vimdoc',
    'snakemake',
  },
  ignore_install = {
    'latex',
  },
  auto_install = true,
  highlight = {
    enable = true,
    disable = { 'latex' },
    additional_vim_regex_highlighting = { 'ruby' },
  },
  disable = function(lang, bufnr)
    return lang == 'yaml' and vim.api.nvim_buf_line_count(bufnr) > 5000
  end,
  indent = { enable = true, disable = { 'ruby' } },
}
