return {
  {
    'rcarriga/nvim-notify',
    event = 'VeryLazy',
    opts = {
      -- ~40% editor width; wrap so long messages drop down instead of truncating.
      max_width = function()
        return math.max(40, math.floor(vim.o.columns * 0.4))
      end,
      max_height = function()
        return math.floor(vim.o.lines * 0.4)
      end,
      minimum_width = 40,
      render = 'wrapped-compact',
      stages = 'fade',
      timeout = 3000,
      top_down = true,
    },
    config = function(_, opts)
      local notify = require 'notify'
      notify.setup(opts)

      -- Suppress noisy LSP RPC failures; real errors stay in inline diagnostics.
      vim.notify = function(msg, level, nopts)
        local text = type(msg) == 'string' and msg or table.concat(msg, '\n')
        if text:find('RPC%[Error%]', 1, false) or text:find('%[LSP%]', 1, false) or text:find('No information available', 1, true) then
          return
        end
        notify(msg, level, nopts)
      end
    end,
  },
}
