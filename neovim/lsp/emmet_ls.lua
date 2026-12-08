---@brief
---
--- https://github.com/aca/emmet-ls
---
--- Emmet Language Server
---
--- Installation:
--- npm install -g emmet-ls
---
return {
  cmd = { 'emmet-ls', '--stdio' },
  filetypes = {
    'html',
    'css',
    'scss',
    'less',
    'javascript',
    'javascriptreact',
    'typescript',
    'typescriptreact',
    'vue',
    'svelte',
    'php',
  },
  root_markers = {
    'package.json',
    '.git',
  },
  settings = {
    emmet = {
      showSuggestionsAsSnippets = true,
      showAbbreviationSuggestions = true,
      expandOnTab = true,
      variables = {
        lang = 'zh-CN',
        charset = 'UTF-8',
      },
      syntaxProfiles = {
        html = 'xhtml',
        css = 'css',
        javascript = 'jsx',
        typescript = 'jsx',
        vue = 'html',
      },
      preferences = {
        bem_elementSeparator = '__',
        bem_modifierSeparator = '--',
        filter_commentAfter = '\n<!-- /[#ID][.CLASS] -->',
        output_formatForceIndentation = true,
        output_formatIndentSize = 2,
        output_formatWrapLineLength = 120,
      },
    },
  },
}