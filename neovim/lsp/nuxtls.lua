---@brief
---
--- https://github.com/volarjs/nuxt-language-server
---
--- Nuxt Language Server
---
--- Installation:
--- npm install -g @nuxtjs/language-server
---
return {
  cmd = { 'nuxt-language-server', '--stdio' },
  filetypes = { 'vue', 'typescript', 'javascript', 'json' },
  root_markers = {
    'nuxt.config.ts',
    'nuxt.config.js',
    'nuxt.config.mjs',
    'nuxt.config.cjs',
    'package.json',
    '.git',
  },
  init_options = {
    typescript = {
      tsdk = './node_modules/typescript/lib',
    },
    environment = 'node',
    devServer = {
      port = 3000,
    },
  },
  settings = {
    nuxt = {
      devServer = {
        path = '/nuxt-dev-server',
        port = 3000,
      },
      telemetry = false,
    },
  },
}