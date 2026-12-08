---@brief
---
--- https://github.com/stylelint/vscode-stylelint
---
--- Stylelint Language Server
---
--- Installation:
--- npm install -g vscode-stylelint
---
return {
  cmd = { 'vscode-stylelint', '--stdio' },
  filetypes = {
    'css',
    'scss',
    'less',
    'sugarss',
    'vue',
    'astro',
    'svelte',
  },
  root_markers = {
    '.stylelintrc',
    '.stylelintrc.js',
    '.stylelintrc.cjs',
    '.stylelintrc.json',
    '.stylelintrc.yaml',
    '.stylelintrc.yml',
    'stylelint.config.js',
    'stylelint.config.cjs',
    'package.json',
    '.git',
  },
  settings = {
    stylelintplus = {
      cssInJs = true,
      validate = {
        'css',
        'scss',
        'less',
        'sugarss',
      },
      autoFixOnSave = true,
      autoFixOnFormat = true,
      config = nil,
      configBasedir = nil,
      customSyntax = nil,
      ignoreDisables = false,
      reportNeedlessDisables = false,
      reportInvalidScopeDisables = false,
      stylelintPath = nil,
      packageManager = 'npm',
      snippets = {
        showDocumentation = true,
      },
    },
  },
}