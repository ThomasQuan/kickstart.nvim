return {
  {
    'folke/noice.nvim',
    event = 'VeryLazy',
    opts_extend = { 'routes' },
    dependencies = {
      'MunifTanjim/nui.nvim',
      'rcarriga/nvim-notify',
    },
    opts = {
      routes = {
        {
          filter = {
            event = 'lsp',
            kind = 'progress',
            any = {
              { find = 'pyright' },
            },
          },
          opts = { skip = true },
        },
      },
      lsp = {
        override = {
          ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
          ['vim.lsp.util.stylize_markdown'] = true,
          ['cmp.entry.get_documentation'] = true,
        },
      },
      presets = {
        bottom_search = true,
        command_palette = false,
        long_message_to_split = true,
        inc_rename = false,
        lsp_doc_border = false,
      },
    },
    config = function(_, opts)
      require('noice').setup(opts)

      -- Noice's floating cmdline / ui.select compete with Mason's window (search & language filter appear behind it).
      local mason_group = vim.api.nvim_create_augroup('noice-mason', { clear = true })
      vim.api.nvim_create_autocmd('FileType', {
        group = mason_group,
        pattern = 'mason',
        callback = function()
          require('noice').disable()
        end,
      })
      vim.api.nvim_create_autocmd('BufLeave', {
        group = mason_group,
        callback = function(args)
          if vim.bo[args.buf].filetype == 'mason' then
            require('noice').enable()
          end
        end,
      })
    end,
  },
}
