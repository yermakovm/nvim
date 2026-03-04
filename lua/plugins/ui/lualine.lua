return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    require('lualine').setup({
      options = {
        component_separators = "",
        section_separators = "",
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff' },
        lualine_c = { 'filename' },
        lualine_x = { {
          'lsp_status',
          icon = ' ',
          symbols = {
            done = '',
          },
        } },
        lualine_y = { 'progress' },
        lualine_z = { 'location' }
      },
     tabline = {
       lualine_a = {
         {
           'buffers',
           symbols = { modified = ' ●', alternate_file = '', directory = '  ' }
         }
       },
       lualine_b = {},
       lualine_c = {},
       lualine_x = {},
       lualine_y = {},
       lualine_z = { 'tabs' },
     }
    })
  end
}


