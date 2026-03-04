return {
	'echasnovski/mini.nvim',
	version = '*',
	config = function()
		require('mini.align').setup {}
    require('mini.comment').setup {} -- gcc, gc
		require('mini.surround').setup {} -- sa, sh, sr, sd
		require('mini.cursorword').setup {}
		require('mini.pairs').setup {}
		require('mini.bracketed').setup {} -- bracket navigation
		require('mini.icons').setup {
    }

		local hipatterns = require('mini.hipatterns')
		hipatterns.setup({
			highlighters = {
				-- Highlight standalone 'FIXME', 'HACK', 'TODO', 'NOTE'
				fixme     = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
				hack      = { pattern = '%f[%w]()HACK()%f[%W]', group = 'MiniHipatternsHack' },
				todo      = { pattern = '%f[%w]()TODO()%f[%W]', group = 'MiniHipatternsTodo' },
				note      = { pattern = '%f[%w]()NOTE()%f[%W]', group = 'MiniHipatternsNote' },

				-- Highlight hex color strings (`#rrggbb`) using that color
				hex_color = hipatterns.gen_highlighter.hex_color(),
			},
		})
	end
}
