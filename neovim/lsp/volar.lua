---@brief
---
--- https://github.com/vuejs/language-tools
---
--- Vue Language Server (Volar) for Vue 3
---
--- Installation:
--- npm install -g @vue/language-server
---
return {
  cmd = { 'vue-language-server', '--stdio' },
  filetypes = { 'vue' },
  root_markers = {
    'package.json',
    'vue.config.js',
    'vite.config.js',
    'nuxt.config.ts',
    'nuxt.config.js',
    '.git',
  },
  init_options = {
    typescript = {
      tsdk = './node_modules/typescript/lib',
    },
    vue = {
      hybridMode = true,
    },
  },
  settings = {
    vue = {
      complete = {
        casing = {
          props = 'camel',
          tags = 'pascal',
        },
      },
      format = {
        template = {
          indentSize = 2,
          useTabs = false,
        },
        script = {
          indentSize = 2,
          useTabs = false,
        },
        style = {
          indentSize = 2,
          useTabs = false,
        },
      },
    },
    javascript = {
      format = {
        semicolons = 'insert',
      },
    },
    typescript = {
      format = {
        semicolons = 'insert',
      },
    },
  },
}