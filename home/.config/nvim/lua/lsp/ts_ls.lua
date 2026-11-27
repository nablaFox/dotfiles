local handlers = require("plugins.lsp.handlers")

return {
  on_attach = handlers.format_on_save,
  settings = {
    typescript = {
      format = {
        semicolons = 'remove',
      },
    },
    javascript = {
      format = {
        semicolons = 'remove',
      },
    },
  },
}
