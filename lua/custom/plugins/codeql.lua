return {
  {
    'zbirenbaum/copilot.lua',
    cmd = 'Copilot',
    event = 'InsertEnter',
    config = function()
      require('copilot').setup {
        filetypes = {
          yaml = true,
        },
      }
    end,
    opts = {
      suggestion = { enabled = false },
      panel = { enabled = false },
    },
  },
  {
    'giuxtaposition/blink-cmp-copilot',
  },
}
