---@brief
---
--- https://github.com/sveltejs/language-tools
---
--- Svelte Language Server
---
--- Installation:
--- npm install -g svelte-language-server
---
return {
  cmd = { 'svelteserver', '--stdio' },
  filetypes = { 'svelte' },
  root_markers = {
    'package.json',
    'svelte.config.js',
    'svelte.config.cjs',
    'svelte.config.mjs',
    '.git',
  },
  settings = {
    svelte = {
      plugin = {
        typescript = {
          enabled = true,
          diagnostics = {
            enable = true,
          },
          hover = {
            enable = true,
          },
          completions = {
            enable = true,
          },
          documentSymbols = {
            enable = true,
          },
          codeActions = {
            enable = true,
          },
        },
        html = {
          enable = true,
          hover = {
            enable = true,
          },
          completions = {
            enable = true,
          },
          documentSymbols = {
            enable = true,
          },
          tagComplete = {
            enable = true,
          },
        },
        css = {
          enable = true,
          hover = {
            enable = true,
          },
          completions = {
            enable = true,
          },
          documentColors = {
            enable = true,
          },
          documentSymbols = {
            enable = true,
          },
          selectionRange = {
            enable = true,
          },
        },
      },
      format = {
        enable = true,
        config = {
          svelteSortOrder = 'options-scripts-markup-styles',
          svelteStrictMode = false,
          svelteAllowShorthand = true,
          svelteIndentScriptAndStyle = true,
        },
      },
      compilerWarnings = {
        ['css-unused-selector'] = 'ignore',
      },
    },
    typescript = {
      inlayHints = {
        parameterNames = {
          enabled = 'all',
        },
        parameterTypes = {
          enabled = true,
        },
        variableTypes = {
          enabled = true,
        },
        propertyDeclarationTypes = {
          enabled = true,
        },
        functionLikeReturnTypes = {
          enabled = true,
        },
        enumMemberValues = {
          enabled = true,
        },
      },
    },
  },
}