---@brief
---
--- https://github.com/sublimelsp/LSP-tailwindcss
---
--- Tailwind CSS Language Server
---
--- Installation:
--- npm install -g @tailwindcss/language-server
---
return {
  cmd = { 'tailwindcss-language-server', '--stdio' },
  filetypes = {
    'html',
    'css',
    'scss',
    'javascript',
    'javascriptreact',
    'typescript',
    'typescriptreact',
    'vue',
    'svelte',
    'astro',
  },
  root_markers = {
    'tailwind.config.js',
    'tailwind.config.ts',
    'tailwind.config.cjs',
    'postcss.config.js',
    'postcss.config.ts',
    'postcss.config.cjs',
    'package.json',
    '.git',
  },
  settings = {
    tailwindCSS = {
      validate = true,
      lint = {
        cssConflict = 'warning',
        invalidApply = 'error',
        invalidScreen = 'error',
        invalidVariant = 'error',
        invalidConfigPath = 'error',
        invalidTailwindDirective = 'error',
        recommendedVariantOrder = 'warning',
      },
      classAttributes = {
        'class',
        'className',
        'class:list',
        'classList',
        'ngClass',
      },
      includeLanguages = {
        typescript = 'javascript',
        typescriptreact = 'javascript',
        ['vue-html'] = 'html',
      },
      emmetCompletions = true,
      hovers = true,
      suggestions = true,
      codeActions = true,
      experimental = {
        classRegex = {
          { 'cva\\(([^)]*)\\)', '[\'"`]([^\'"`]*).*?[\'"`]' },
          { 'cx\\(([^)]*)\\)', '(?:\'|\"|`)([^\'"`]*)(?:\'|\"|`)' },
        },
      },
    },
  },
}