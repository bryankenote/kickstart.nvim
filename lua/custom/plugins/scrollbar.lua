return {
  'petertriho/nvim-scrollbar',
  branch = 'v1', -- main is v2 now (breaking config changes), see issue #121
  init = function()
    vim.g.scrollbar_v2_notice = false
  end,
  event = { 'BufReadPre', 'BufNewFile' },
  config = function()
    local colors = require('vscode.colors').get_colors()
    require('scrollbar.handlers.gitsigns').setup()

    require('scrollbar').setup {
      handlers = {
        handle = true,
        cursor = false,
        search = true,
        gitsigns = true,
        diagnostic = true,
      },
      handle = {
        color = '#595959',
      },
      marks = {
        search = { color = colors.d_yellow_30 },
      },
    }
  end,
}
