local ensure_installed = {
  'lua_ls',
  'clangd',
  'eslint',
  'html',
  'jsonls',
  'cssls',
  'ts_ls',
}

return {
  { 'mason-org/mason.nvim', build = ':MasonUpdate', opts = {} },

  {
    'mason-org/mason-lspconfig.nvim',
    dependencies = { 'mason-org/mason.nvim', 'neovim/nvim-lspconfig' },
    opts = {
      ensure_installed = ensure_installed,
      automatic_enable = true,
    },
  },

  {
    'hrsh7th/nvim-cmp',
    dependencies = {
      'hrsh7th/cmp-nvim-lsp',
      { 'L3MON4D3/LuaSnip', version = 'v2.*', build = 'make install_jsregexp' },
    },
    config = function()
      local cmp = require('cmp')
      cmp.setup {
        mapping = {
          ['<CR>'] = cmp.mapping.confirm {
            behavior = cmp.ConfirmBehavior.Insert,
            select = true,
          },
        },
        sources = { { name = 'nvim_lsp' }, { name = 'path' }, { name = 'buffer' } },
      }
    end,
  },

  {
    'neovim/nvim-lspconfig',
    dependencies = { 'hrsh7th/cmp-nvim-lsp' },
    config = function()
      vim.lsp.config('*', {
        capabilities = require('cmp_nvim_lsp').default_capabilities(),
      })

      require('plugins.lsp.handlers').setup()

      function OpenDiagnosticIfNoFloat()
        for _, winid in pairs(vim.api.nvim_tabpage_list_wins(0)) do
          if vim.api.nvim_win_get_config(winid).zindex then return end
        end
        vim.diagnostic.open_float(nil, {
          scope = 'cursor',
          focusable = false,
          close_events = { 'CursorMoved', 'CursorMovedI', 'BufHidden', 'InsertCharPre', 'WinLeave' },
        })
      end

      vim.api.nvim_create_augroup('lsp_diagnostics_hold', { clear = true })

      vim.api.nvim_create_autocmd('CursorHold', {
        pattern = '*',
        command = 'lua OpenDiagnosticIfNoFloat()',
        group = 'lsp_diagnostics_hold',
      })

      vim.diagnostic.config({
        virtual_text = false,
        signs = false,
        underline = true,
        update_in_insert = false,
        float = { source = 'if_many', border = 'rounded' },
      })
    end,
  },
}
