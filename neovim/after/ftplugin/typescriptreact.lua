-- TypeScript/React 文件类型配置
vim.filetype.add({
  extension = {
    ts = 'typescript',
    tsx = 'typescriptreact',
  },
  pattern = {
    ['*.ts'] = 'typescript',
    ['*.tsx'] = 'typescriptreact',
  },
})


-- TypeScript/React 特定设置
vim.opt_local.expandtab = true
vim.opt_local.shiftwidth = 2
vim.opt_local.tabstop = 2
vim.opt_local.softtabstop = 2
