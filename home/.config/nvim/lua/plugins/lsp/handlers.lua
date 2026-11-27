local M = {}

function M.setup()
  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('lsp_attach', { clear = true }),
    callback = function(args)
      local bufnr = args.buf
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      if not client then return end

      local map = function(lhs, rhs, desc, opts)
        opts = vim.tbl_extend('force', { buffer = bufnr, desc = desc }, opts or {})
        vim.keymap.set('n', lhs, rhs, opts)
      end

      map('<leader>rn', vim.lsp.buf.rename, 'rename symbol')
      map('gd', vim.lsp.buf.definition, 'go to definition')
      map('gy', vim.lsp.buf.type_definition, 'go to type definition')
      map('gi', vim.lsp.buf.implementation, 'go to implementation')
      map('gr', vim.lsp.buf.references, 'list references')
      map('<leader>re', function() vim.lsp.buf.code_action({ context = { only = { 'refactor' } } }) end, 'refactor')
      map('<leader>a', vim.lsp.buf.code_action, 'code actions', { nowait = true })
      map('<leader>ac', vim.lsp.buf.code_action, 'code actions at cursor', { nowait = true })
      map('<leader>as', vim.lsp.buf.code_action, 'source code actions', { nowait = true })
      map('<leader>qf', function() vim.lsp.buf.code_action({ context = { only = { 'quickfix' } } }) end, 'quick fix',
        { nowait = true })
      map('<leader>cl', vim.lsp.codelens.run, 'code lens action', { nowait = true })

      vim.keymap.set('x', '<leader>r', function()
        vim.lsp.buf.code_action({ context = { only = { 'refactor' } } })
      end, { buffer = bufnr, desc = 'refactor selected' })
    end,
  })
end

return M
