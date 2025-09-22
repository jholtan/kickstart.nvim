-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  vim.api.nvim_create_user_command('LspCapabilities', function()
    local curBuf = vim.api.nvim_get_current_buf()
    local clients = vim.lsp.get_clients { bufnr = curBuf }

    for _, client in pairs(clients) do
      if client.name ~= 'null-ls' then
        local capAsList = {}
        for key, value in pairs(client.server_capabilities) do
          if value and key:find 'Provider' then
            local capability = key:gsub('Provider$', '')
            table.insert(capAsList, '- ' .. capability)
          end
        end
        table.sort(capAsList)
        local msg = '# ' .. client.name .. ':\n' .. table.concat(capAsList, '\n')
        vim.notify(msg, vim.log.levels.TRACE, {
          on_open = function(win)
            local buf = vim.api.nvim_win_get_buf(win)
            vim.api.nvim_set_option_value('filetype', 'markdown', { buf = buf })
          end,
          timeout = 14000,
        })
        vim.fn.setreg('+', 'Capabilities = ' .. vim.inspect(client.server_capabilities))
      end
    end
  end, {}),
}
