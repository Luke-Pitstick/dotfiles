require "nvchad.options"

local opt = vim.opt

opt.backup = false
opt.swapfile = false
-- opt.colorcolumn = "100"  -- disabled: use virtual text ruler instead
opt.relativenumber = false
opt.list = true

-- Enable cursorline (like Helix)
opt.cursorline = true

-- Vertical cursor (line) in insert mode, block in normal mode
opt.guicursor = "n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20"

-- Ensure true colors for proper theme rendering
opt.termguicolors = true

-- Feature toggles
vim.g.format_on_save = true
vim.g.copilot_enabled = true

-- Additional transparency settings via autocommand
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    -- Ensure transparency is maintained after colorscheme changes
    local transparent_groups = {
      "Normal",
      "NormalNC",
      "NormalFloat",
      "EndOfBuffer",
      "SignColumn",
      "FoldColumn",
      "StatusLine",
      "StatusLineNC",
      "NvimTreeNormal",
      "NvimTreeNormalNC",
      "NvimTreeWinSeparator",
      "TbLineFill",
      "TblineHead",
    }

    for _, group in ipairs(transparent_groups) do
      vim.cmd(string.format("hi %s guibg=NONE ctermbg=NONE", group))
    end
  end,
})
