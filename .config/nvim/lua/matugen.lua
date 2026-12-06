 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#061837',
    base01 = '#0c2145',
    base02 = '#0d2859',
    base03 = '#60656f',
    base04 = '#afb1b6',
    base05 = '#f2f2f3',
    base06 = '#f2f2f3',
    base07 = '#f2f2f3',
    base08 = '#fd4663',
    base09 = '#b147eb',
    base0A = '#5f47eb',
    base0B = '#5e91ed',
    base0C = '#ce8cf2',
    base0D = '#8cb1f2',
    base0E = '#9b8cf2',
    base0F = '#c3baf8',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f2f2f3',          bg = '#061837' })
  hi('TelescopeBorder',         { fg = '#60656f',             bg = '#061837' })
  hi('TelescopePromptNormal',   { fg = '#f2f2f3',          bg = '#061837' })
  hi('TelescopePromptBorder',   { fg = '#60656f',             bg = '#061837' })
  hi('TelescopePromptPrefix',   { fg = '#5e91ed',             bg = '#061837' })
  hi('TelescopePromptCounter',  { fg = '#afb1b6',  bg = '#061837' })
  hi('TelescopePromptTitle',    { fg = '#061837',             bg = '#5e91ed' })
  hi('TelescopePreviewTitle',   { fg = '#061837',             bg = '#5f47eb' })
  hi('TelescopeResultsTitle',   { fg = '#061837',             bg = '#b147eb' })
  hi('TelescopeSelection',      { fg = '#f2f2f3',          bg = '#0d2859' })
  hi('TelescopeSelectionCaret', { fg = '#5e91ed',             bg = '#0d2859' })
  hi('TelescopeMatching',       { fg = '#5e91ed',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f2f2f3',          bg = '#061837' })
  hi('MiniPickBorder',         { fg = '#60656f',             bg = '#061837' })
  hi('MiniPickPrompt',   { fg = '#f2f2f3',          bg = '#061837' })
  hi('MiniPickPromptPrefix',   { fg = '#5e91ed',             bg = '#061837' })
  hi('MiniPickBorderText',    { fg = '#061837',             bg = '#5e91ed' })
  hi('MiniPickMatchCurrent',      { fg = '#f2f2f3',          bg = '#0d2859' })
  hi('MiniPickPromptCaret', { fg = '#5e91ed',             bg = '#0d2859' })
  hi('MiniPickMatchRanges',       { fg = '#5e91ed',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
