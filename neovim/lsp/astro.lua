---@brief
---
--- https://github.com/astro-build/astro-language-server
---
--- Astro Language Server
---
--- Installation:
--- npm install -g @astrojs/language-server
---
return {
  cmd = { 'astro-ls', '--stdio' },
  filetypes = { 'astro' },
  root_markers = {
    'package.json',
    'astro.config.js',
    'astro.config.mjs',
    'astro.config.ts',
    'tsconfig.json',
    '.git',
  },
  init_options = {
    typescript = {
      tsdk = './node_modules/typescript/lib',
    },
  },
  settings = {
    astro = {
      typescript = {
        enabled = true,
      },
      diagnostics = {
        enable = true,
      },
      format = {
        enable = true,
        formattingOptions = {
          lineWidth = 80,
          indentStyle = 'space',
          indentSize = 2,
        },
      },
      completion = {
        enable = true,
        triggerOnType = true,
      },
      hover = {
        enable = true,
      },
      documentSymbols = {
        enable = true,
      },
      definition = {
        enable = true,
      },
      references = {
        enable = true,
      },
      codeAction = {
        enable = true,
      },
      codeLens = {
        enable = true,
      },
      colorPresentation = {
        enable = true,
      },
      rename = {
        enable = true,
      },
    },
  },
}