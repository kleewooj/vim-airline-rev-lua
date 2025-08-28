local M = {}

-- Default configuration
M.config = {
  -- Tabline settings
  tabline = {
    enabled = true,
  },
  
  -- Theme settings
  theme = 'dark',
  
  -- Mode mappings
  mode_map = {
    n = 'NORMAL',
    i = 'INSERT',
    R = 'REPLACE',
    v = 'VISUAL',
    V = 'V-LINE',
    [''] = 'V-BLOCK',
    c = 'COMMAND',
    t = 'TERMINAL',
  },
  
  -- Extensions to load
  extensions = {
    'tabline',
    'branch',
    'hunks',
  },
  
  -- Optional settings
  detect = {
    modified = true,
    paste = true,
    spell = true,
    crypt = true,
  }
}

-- Setup function
function M.setup(opts)
  -- Merge user config with default config
  M.config = vim.tbl_deep_extend('force', M.config, opts or {})
  
  -- Apply Vim-specific settings
  vim.g.airline_extensions_tabline_enabled = M.config.tabline.enabled and 1 or 0
  vim.g.airline_theme = M.config.theme
  vim.g['airline_mode_map'] = M.config.mode_map
  
  -- Configure detection settings
  vim.g.airline_detect_modified = M.config.detect.modified and 1 or 0
  vim.g.airline_detect_paste = M.config.detect.paste and 1 or 0
  vim.g.airline_detect_spell = M.config.detect.spell and 1 or 0
  vim.g.airline_detect_crypt = M.config.detect.crypt and 1 or 0
  
  -- Load extensions
  for _, ext in ipairs(M.config.extensions) do
    vim.cmd('runtime autoload/airline/extensions/' .. ext .. '.vim')
  end
end

return M