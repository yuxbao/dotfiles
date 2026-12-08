---@brief
---
--- https://github.com/spring-projects/sts4
---
--- Spring Boot Language Server
---
--- Installation:
--- VSCode Extension: https://marketplace.visualstudio.com/items?itemName=pivotal.vscode-boot-dev-pack
---
return {
  cmd = {
    'java',
    '-jar',
    vim.fn.expand('$HOME/.config/nvim/spring-boot-language-server/org.springframework.boot.ide.vscode.boot-language-server-*.jar'),
    '--stdio',
  },
  filetypes = { 'java', 'properties', 'yaml', 'xml' },
  root_markers = {
    'pom.xml',
    'build.gradle',
    'build.gradle.kts',
    'application.properties',
    'application.yml',
    'application.yaml',
    '.git',
  },
  settings = {
    boot = {
      java = {
        sourceLevel = '17',
        targetLevel = '17',
      },
      validation = {
        enabled = true,
        mode = 'manual',
      },
      beans = {
        enabled = true,
        validation = {
          enabled = true,
        },
      },
      codeLens = {
        enabled = true,
      },
      liveHints = {
        enabled = true,
      },
      properties = {
        enabled = true,
        hints = {
          enabled = true,
          keys = {
            enabled = true,
            values = {
              enabled = true,
            },
          },
        },
        metadata = {
          enabled = true,
        },
      },
      maven = {
        enabled = true,
        downloadSources = true,
      },
      gradle = {
        enabled = true,
        wrapper = {
          enabled = true,
        },
      },
      http = {
        enabled = true,
        endpoints = {
          enabled = true,
          mapping = {
            enabled = true,
          },
        },
      },
      test = {
        enabled = true,
        run = {
          enabled = true,
        },
        debug = {
          enabled = true,
        },
      },
    },
  },
}