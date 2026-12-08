---@brief
---
--- https://github.com/eslint/eslint
---
--- ESLint Language Server
---
--- Installation:
--- npm install -g vscode-langservers-extracted
---
return {
  cmd = { 'vscode-eslint-language-server', '--stdio' },
  filetypes = {
    'javascript',
    'javascriptreact',
    'typescript',
    'typescriptreact',
    'vue',
    'svelte',
    'astro',
  },
  root_markers = {
    '.eslintrc',
    '.eslintrc.js',
    '.eslintrc.cjs',
    '.eslintrc.yaml',
    '.eslintrc.yml',
    '.eslintrc.json',
    'eslint.config.js',
    'eslint.config.cjs',
    'eslint.config.mjs',
    'package.json',
    '.git',
  },
  settings = {
    validate = 'on',
    packageManager = 'npm',
    useESLintClass = false,
    codeAction = {
      disableRuleComment = {
        enable = true,
        location = 'separateLine',
      },
      showDocumentation = {
        enable = true,
      },
    },
    codeActionOnSave = {
      enable = true,
      mode = 'all',
    },
    format = true,
    quiet = false,
    onIgnoredFiles = 'off',
    rulesCustomizations = {},
    run = 'onType',
    problems = {
      shortenToSingleLine = false,
    },
    workingDirectory = {
      mode = 'auto',
    },
    experimental = {
      useFlatConfig = false,
    },
  },
}