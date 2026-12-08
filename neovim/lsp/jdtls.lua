---@brief
---
--- https://github.com/redhat-developer/vscode-java
---
--- Java Language Server (jdtls)
---
--- Installation:
--- 1. Install Eclipse JDT LS
--- 2. Or use vscode-java extension
---
return {
  cmd = {
    'java',
    '-Declipse.application=org.eclipse.jdt.ls.core.id1',
    '-Dosgi.bundles.defaultStartLevel=4',
    '-Declipse.product=org.eclipse.jdt.ls.core.product',
    '-Dlog.protocol=true',
    '-Dlog.level=ALL',
    '-Xmx1G',
    '--add-modules=ALL-SYSTEM',
    '--add-opens',
    'java.base/java.util=ALL-UNNAMED',
    '--add-opens',
    'java.base/java.lang=ALL-UNNAMED',
    '-jar',
    vim.fn.expand('$HOME/.config/nvim/jdtls/plugins/org.eclipse.equinox.launcher_*.jar'),
    '-configuration',
    vim.fn.expand('$HOME/.config/nvim/jdtls/config_mac'),
    '-data',
    vim.fn.expand('$HOME/.cache/jdtls/workspace'),
  },
  filetypes = { 'java' },
  root_markers = {
    'pom.xml',
    'build.gradle',
    'build.gradle.kts',
    'gradle.properties',
    '.git',
  },
  settings = {
    java = {
      configuration = {
        updateBuildConfiguration = 'interactive',
        maven = {
          userSettings = vim.fn.expand('$HOME/.m2/settings.xml'),
        },
        gradle = {
          wrapper = {
            enabled = true,
          },
        },
      },
      codeGeneration = {
        generateComments = true,
        useBlocks = true,
      },
      completion = {
        favoriteStaticMembers = {
          'org.hamcrest.MatcherAssert.assertThat',
          'org.hamcrest.Matchers.*',
          'org.junit.jupiter.api.Assertions.*',
          'org.mockito.Mockito.*',
          'org.mockito.ArgumentMatchers.*',
          'org.junit.Assert.*',
        },
        filteredTypes = {
          'com.sun.*',
          'io.micrometer.shaded.*',
          'java.awt.*',
          'jdk.*',
          'sun.*',
        },
        importOrder = {
          'java',
          'javax',
          'org',
          'com',
        },
      },
      format = {
        enabled = true,
        settings = {
          profile = 'GoogleStyle',
          url = 'https://raw.githubusercontent.com/google/styleguide/gh-pages/eclipse-java-google-style.xml',
        },
      },
      saveActions = {
        organizeImports = true,
      },
      sources = {
        organizeImportsOnSave = true,
      },
      signatureHelp = {
        enabled = true,
      },
      implementationsCodeLens = {
        enabled = true,
      },
      referencesCodeLens = {
        enabled = true,
      },
    },
  },
  init_options = {
    bundles = {
      vim.fn.expand('$HOME/.config/nvim/jdtls/lombok.jar'),
    },
    extendedClientCapabilities = {
      progressReportProvider = true,
      classFileContentsSupport = true,
      generateConstructors = true,
      generateDelegateMethods = true,
      generateToString = true,
      hashCodeEquals = true,
      advancedOrganizeImports = true,
      advancedExtractRefactoring = true,
    },
  },
}