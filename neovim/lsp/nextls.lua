---@brief
---
--- https://github.com/next-ls/next-ls
---
--- Next.js Language Server
---
--- Installation:
--- npm install -g @next-ls/language-server
---
return {
  cmd = { 'next-ls', '--stdio' },
  filetypes = {
    'javascript',
    'javascriptreact',
    'typescript',
    'typescriptreact',
    'json',
  },
  root_markers = {
    'next.config.js',
    'next.config.mjs',
    'next.config.ts',
    'package.json',
    '.git',
  },
  init_options = {
    typescript = {
      tsdk = './node_modules/typescript/lib',
    },
    features = {
      completions = true,
      diagnostics = true,
      documentSymbols = true,
      documentHighlights = true,
      hover = true,
      rename = true,
      workspaceSymbols = true,
      semanticTokens = true,
      codeActions = true,
      definition = true,
      typeDefinition = true,
      implementation = true,
      references = true,
      folding = true,
    },
  },
  settings = {
    next = {
      experimental = {
        turbo = true,
      },
      typescript = {
        enabled = true,
      },
      javascript = {
        enabled = true,
      },
    },
  },
}