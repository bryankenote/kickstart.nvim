return {
  'utilyre/barbecue.nvim',
  name = 'barbecue',
  version = '*',
  event = { 'LspAttach' },
  dependencies = {
    'SmiteshP/nvim-navic',
    'nvim-tree/nvim-web-devicons', -- optional dependency
  },
  opts = {
    -- nvim 0.13 removed the BufModifiedSet event; barbecue (archived) crashes if this is true
    show_modified = false,
    context_follow_icon_color = true,
  },
}
