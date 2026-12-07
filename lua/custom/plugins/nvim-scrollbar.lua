local colors = {
  bg_highlight = '#1d1c19',
  love = '#e82424',
  gold = '#D9A24E',
  rose = '#D9A0A8',
  iris = '#D9A0A8',
  orange = '#D9A24E',
  error = '#e82424',
  warning = '#D9A24E',
  info = '#8ba4b0',
  hint = '#5FC2AE',
  purple = '#D9A0A8',
}

return {
  {
    'petertriho/nvim-scrollbar',
    cond = not vim.g.vscode,
    event = 'BufReadPost',
    config = function()
      require('scrollbar').setup {
        -- You can add more config here
        show = true,
        set_highlights = true,
        handle = {
          color = colors.gold,
        },
        marks = {
          Search = { color = colors.orange },
          Error = { color = colors.love },
          Warn = { color = colors.gold },
          Info = { color = colors.info },
          Hint = { color = colors.iris },
          Misc = { color = colors.purple },
        },
      }
    end,
  },
}
