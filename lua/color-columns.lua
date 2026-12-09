local columns = { python = '80', c = '100', cpp = '100', zig = '80', lua = '100' }

vim.api.nvim_create_autocmd('FileType', {
  pattern = vim.tbl_keys(columns),
  callback = function(args) vim.opt_local.colorcolumn = columns[args.match] end,
})

vim.api.nvim_set_hl(0, 'ColorColumn', { bg = '#282c35' })
