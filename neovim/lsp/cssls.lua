---@brief
---
--- https://github.com/microsoft/vscode-css-languageservice
---
--- CSS Language Server
---
--- Installation:
--- :MasonInstall css-lsp
---
return {
  cmd = { 'vscode-css-language-server', '--stdio' },
  filetypes = {
    'css',
    'scss',
    'less',
    'sass',
    'wxss',
    'vue',
  },
  root_markers = {
    'package.json',
    '.git',
  },
  settings = {
    css = {
      validate = true,
      lint = {
        idSelector = 'warning',
        classSelector = 'warning',
        zeroUnits = 'warning',
        duplicateProperties = 'warning',
        emptyRules = 'warning',
        important = 'warning',
        propertyIgnoredDueToDisplay = 'warning',
        vendorPrefix = 'warning',
        ieHack = 'warning',
        unknownProperties = 'warning',
        unknownVendorSpecificProperties = 'warning',
        universalSelector = 'warning',
      },
      completion = {
        triggerPropertyValueCompletion = true,
        completePropertyWithSemicolon = true,
      },
    },
    less = {
      validate = true,
      lint = {
        idSelector = 'warning',
        classSelector = 'warning',
        zeroUnits = 'warning',
        duplicateProperties = 'warning',
        emptyRules = 'warning',
        important = 'warning',
        propertyIgnoredDueToDisplay = 'warning',
        vendorPrefix = 'warning',
        ieHack = 'warning',
        unknownProperties = 'warning',
        unknownVendorSpecificProperties = 'warning',
        universalSelector = 'warning',
      },
    },
    scss = {
      validate = true,
      lint = {
        idSelector = 'warning',
        classSelector = 'warning',
        zeroUnits = 'warning',
        duplicateProperties = 'warning',
        emptyRules = 'warning',
        important = 'warning',
        propertyIgnoredDueToDisplay = 'warning',
        vendorPrefix = 'warning',
        ieHack = 'warning',
        unknownProperties = 'warning',
        unknownVendorSpecificProperties = 'warning',
        universalSelector = 'warning',
      },
    },
  },
}
