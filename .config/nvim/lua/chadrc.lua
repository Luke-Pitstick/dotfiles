--@type ChadrcConfig
local M = {}

local function lsp()
  if rawget(vim, "lsp") then
    for _, client in ipairs(vim.lsp.get_clients()) do
      local stbufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)

      -- ignore copilot
      if client.attached_buffers[stbufnr] and client.name ~= "copilot" then
        return (vim.o.columns > 100 and "%#St_LspStatus#" .. "   LSP ~ " .. client.name .. " ") or "   LSP "
      end
    end
  end
end

-- Pastel Forest palette (matching your Helix theme)
local colors = {
  bg_dark = "#16161e",
  bg_highlight = "#292e42",
  selection = "#364a82",
  cream = "#f5f2e9",
  green = "#7ba884",
  green_soft = "#9ece6a",
  green_dark = "#4c7254",
  pink = "#d28ea6",
  muted = "#636e72",
  orange = "#ff9e64",
  yellow = "#e0af68",
  blue = "#7aa2f7",
  red = "#f7768e",
}

-- Theme settings go under base46
M.base46 = {
  theme = "kanagawa",
  transparency = true,
  hl_override = {
    -- Transparency - all backgrounds transparent
    Normal = { bg = "NONE", fg = colors.cream },
    NormalFloat = { bg = "NONE", fg = colors.cream },
    NormalNC = { bg = "NONE", fg = colors.cream },
    EndOfBuffer = { bg = "NONE" },
    SignColumn = { bg = "NONE" },
    FoldColumn = { bg = "NONE" },
    VertSplit = { bg = "NONE", fg = colors.muted },
    WinSeparator = { bg = "NONE", fg = colors.muted },

    -- Line numbers - muted like Helix
    LineNr = { fg = colors.muted, bg = "NONE" },
    CursorLineNr = { fg = colors.cream, bold = true, bg = "NONE" },
    CursorLine = { bg = colors.bg_highlight },

    -- Color column (ruler at 100) - subtle like Helix
    ColorColumn = { bg = colors.bg_highlight },

    -- Comments - muted and italic
    Comment = { fg = colors.muted, italic = true },
    ["@comment"] = { fg = colors.muted, italic = true },

    -- Keywords - PINK (import, def, if, return, from, as, not, etc.)
    ["@keyword"] = { fg = colors.pink },
    ["@keyword.return"] = { fg = colors.pink },
    ["@keyword.function"] = { fg = colors.pink },
    ["@keyword.import"] = { fg = colors.pink },
    ["@keyword.conditional"] = { fg = colors.pink },
    ["@keyword.repeat"] = { fg = colors.pink },
    ["@keyword.exception"] = { fg = colors.pink },
    ["@keyword.operator"] = { fg = colors.pink },
    ["@keyword.storage"] = { fg = colors.pink },
    Keyword = { fg = colors.pink },
    Statement = { fg = colors.pink },
    Conditional = { fg = colors.pink },
    Repeat = { fg = colors.pink },
    Exception = { fg = colors.pink },
    Include = { fg = colors.pink },
    Import = { fg = colors.pink },
    PreProc = { fg = colors.pink },

    -- Functions - GREEN
    ["@function"] = { fg = colors.green },
    ["@function.call"] = { fg = colors.green },
    ["@function.builtin"] = { fg = colors.green, bold = true },
    ["@function.method"] = { fg = colors.green },
    ["@method"] = { fg = colors.green },
    ["@method.call"] = { fg = colors.green },
    ["@constructor"] = { fg = colors.green },
    Function = { fg = colors.green },

    -- Strings - SOFT GREEN
    ["@string"] = { fg = colors.green_soft },
    ["@string.escape"] = { fg = colors.pink },
    ["@string.special"] = { fg = colors.pink },
    ["@string.regex"] = { fg = colors.orange },
    String = { fg = colors.green_soft },
    Character = { fg = colors.green_soft },

    -- Variables - CREAM (main text color)
    ["@variable"] = { fg = colors.cream },
    ["@variable.parameter"] = { fg = colors.cream, italic = true },
    ["@variable.member"] = { fg = colors.cream },
    ["@variable.builtin"] = { fg = colors.orange },
    Identifier = { fg = colors.cream },

    -- Types - YELLOW
    ["@type"] = { fg = colors.yellow },
    ["@type.builtin"] = { fg = colors.yellow },
    ["@type.definition"] = { fg = colors.yellow },
    Type = { fg = colors.yellow },
    StorageClass = { fg = colors.pink },
    Structure = { fg = colors.yellow },
    Typedef = { fg = colors.yellow },

    -- Constants/Numbers - ORANGE
    ["@constant"] = { fg = colors.orange },
    ["@constant.builtin"] = { fg = colors.orange, bold = true },
    ["@number"] = { fg = colors.orange },
    ["@number.float"] = { fg = colors.orange },
    ["@boolean"] = { fg = colors.orange },
    Constant = { fg = colors.orange },
    Number = { fg = colors.orange },
    Float = { fg = colors.orange },
    Boolean = { fg = colors.orange },

    -- Operators & Punctuation - CREAM
    ["@operator"] = { fg = colors.cream },
    ["@punctuation"] = { fg = colors.cream },
    ["@punctuation.bracket"] = { fg = colors.cream },
    ["@punctuation.delimiter"] = { fg = colors.cream },
    ["@punctuation.special"] = { fg = colors.pink },
    Operator = { fg = colors.cream },
    Delimiter = { fg = colors.cream },

    -- Labels - BLUE
    ["@label"] = { fg = colors.blue },
    Label = { fg = colors.blue },

    -- Properties/Attributes - PINK
    ["@property"] = { fg = colors.cream },
    ["@attribute"] = { fg = colors.pink },
    ["@tag"] = { fg = colors.pink },
    ["@tag.attribute"] = { fg = colors.cream },
    ["@tag.delimiter"] = { fg = colors.cream },

    -- Namespace
    ["@namespace"] = { fg = colors.cream },
    ["@module"] = { fg = colors.cream },

    -- Selection & Search
    Visual = { bg = colors.selection },
    Search = { fg = colors.bg_dark, bg = colors.green },
    IncSearch = { fg = colors.bg_dark, bg = colors.pink },
    CurSearch = { fg = colors.bg_dark, bg = colors.pink },

    -- Diagnostics
    DiagnosticError = { fg = colors.red },
    DiagnosticWarn = { fg = colors.yellow },
    DiagnosticInfo = { fg = colors.blue },
    DiagnosticHint = { fg = colors.green },
    DiagnosticUnderlineError = { sp = colors.red, undercurl = true },
    DiagnosticUnderlineWarn = { sp = colors.yellow, undercurl = true },
    DiagnosticUnderlineInfo = { sp = colors.blue, undercurl = true },
    DiagnosticUnderlineHint = { sp = colors.green, undercurl = true },

    -- Diff
    DiffAdd = { fg = colors.green },
    DiffChange = { fg = colors.yellow },
    DiffDelete = { fg = colors.red },
    DiffText = { fg = colors.blue },

    -- Pmenu (completion menu)
    Pmenu = { bg = colors.bg_dark, fg = colors.cream },
    PmenuSel = { bg = colors.green, fg = colors.bg_dark },
    PmenuSbar = { bg = colors.bg_dark },
    PmenuThumb = { bg = colors.muted },

    -- Cursor
    Cursor = { fg = colors.bg_dark, bg = colors.cream },
    iCursor = { fg = colors.bg_dark, bg = colors.pink },
    CursorIM = { fg = colors.bg_dark, bg = colors.pink },

    -- Statusline modes - GREEN for normal, PINK for insert (like Helix)
    St_NormalMode = { fg = colors.bg_dark, bg = colors.green, bold = true },
    St_InsertMode = { fg = colors.bg_dark, bg = colors.pink, bold = true },
    St_VisualMode = { fg = colors.bg_dark, bg = colors.cream, bold = true },
    St_ReplaceMode = { fg = colors.bg_dark, bg = colors.orange, bold = true },
    St_CommandMode = { fg = colors.bg_dark, bg = colors.yellow, bold = true },
    St_TerminalMode = { fg = colors.bg_dark, bg = colors.green, bold = true },
    St_NTerminalMode = { fg = colors.bg_dark, bg = colors.green, bold = true },
    St_ConfirmMode = { fg = colors.bg_dark, bg = colors.pink, bold = true },

    -- Statusline components
    St_file = { fg = colors.cream, bg = "NONE" },
    St_file_sep = { fg = colors.bg_dark, bg = "NONE" },
    St_cwd = { fg = colors.cream, bg = "NONE" },
    St_cwd_sep = { fg = colors.bg_dark, bg = "NONE" },
    St_pos_text = { fg = colors.cream, bg = "NONE" },
    St_pos_sep = { fg = colors.bg_dark, bg = "NONE" },
    St_Lsp = { fg = colors.green, bg = "NONE" },
    St_LspMsg = { fg = colors.green, bg = "NONE" },
    St_EmptySpace = { bg = "NONE" },
    StatusLine = { bg = "NONE" },

    -- Tree and other UI
    NvimTreeNormal = { bg = "NONE", fg = colors.cream },
    NvimTreeNormalNC = { bg = "NONE", fg = colors.cream },
    NvimTreeWinSeparator = { bg = "NONE", fg = colors.muted },
    NvimTreeFolderName = { fg = colors.cream },
    NvimTreeFolderIcon = { fg = colors.green },
    NvimTreeOpenedFolderName = { fg = colors.green },
    NvimTreeEmptyFolderName = { fg = colors.muted },
    NvimTreeRootFolder = { fg = colors.pink, bold = true },
    NvimTreeSpecialFile = { fg = colors.pink },
    NvimTreeGitDirty = { fg = colors.yellow },
    NvimTreeGitNew = { fg = colors.green },
    NvimTreeGitDeleted = { fg = colors.red },

    -- Tabufline (buffer tabs)
    TbLineBufOn = { bg = "NONE", fg = colors.cream, bold = true },
    TbLineBufOff = { bg = "NONE", fg = colors.muted },
    TbLineBufOnModified = { bg = "NONE", fg = colors.green },
    TbLineBufOffModified = { bg = "NONE", fg = colors.green },
    TbLineBufOnClose = { bg = "NONE", fg = colors.red },
    TbLineBufOffClose = { bg = "NONE", fg = colors.muted },
    TblineHead = { bg = "NONE" },
    TbLineFill = { bg = "NONE" },
    TblineTabOn = { bg = "NONE", fg = colors.cream, bold = true },
    TblineTabOff = { bg = "NONE", fg = colors.muted },
    TblineTabNewBtn = { bg = "NONE", fg = colors.cream },
    TbLineThemeToggleBtn = { bg = "NONE", fg = colors.cream },
    TbLineCloseAllBufsBtn = { bg = "NONE", fg = colors.red },

    -- Telescope
    TelescopeNormal = { bg = "NONE" },
    TelescopeBorder = { bg = "NONE", fg = colors.muted },
    TelescopePromptBorder = { bg = "NONE", fg = colors.green },
    TelescopePromptNormal = { bg = "NONE", fg = colors.cream },
    TelescopePromptPrefix = { fg = colors.green },
    TelescopePreviewTitle = { fg = colors.bg_dark, bg = colors.green },
    TelescopePromptTitle = { fg = colors.bg_dark, bg = colors.pink },
    TelescopeResultsTitle = { fg = colors.bg_dark, bg = colors.cream },
    TelescopeSelection = { bg = colors.bg_highlight, fg = colors.cream },
    TelescopeMatching = { fg = colors.pink, bold = true },

    -- Indent guides
    IblIndent = { fg = colors.muted },
    IblScope = { fg = colors.green },

    -- Treesitter context
    TreesitterContext = { bg = colors.bg_dark },

    -- Which key
    WhichKey = { fg = colors.pink },
    WhichKeyGroup = { fg = colors.green },
    WhichKeyDesc = { fg = colors.cream },
    WhichKeySeparator = { fg = colors.muted },
    WhichKeyFloat = { bg = "NONE" },

    -- Git signs
    GitSignsAdd = { fg = colors.green, bg = "NONE" },
    GitSignsChange = { fg = colors.yellow, bg = "NONE" },
    GitSignsDelete = { fg = colors.red, bg = "NONE" },

    -- Mason
    MasonNormal = { bg = "NONE" },

    -- Lazy
    LazyNormal = { bg = "NONE" },
  },
}

-- UI component settings go under ui
M.ui = {
  tabufline = {
    order = { "treeOffset", "buffers", "tabs" },
  },
  statusline = {
    separator_style = "block",
    modules = {
      lsp = lsp,
    },
  },
}

-- Auto-detect and set Python path for Pyright
local lsp_group = vim.api.nvim_create_augroup("PythonLspGroup", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  group = lsp_group,
  callback = function()
    local venv = os.getenv("VIRTUAL_ENV") or vim.fn.finddir("venv", ".;") or vim.fn.finddir(".venv", ".;")
    if venv ~= "" and venv ~= nil then
      local python_path = venv .. "/bin/python"
      if vim.fn.filereadable(python_path) == 1 then
        local clients = vim.lsp.get_clients({ bufnr = 0, name = "pyright" })
        for _, client in ipairs(clients) do
          local new_settings = { python = { pythonPath = python_path } }
          client.config.settings = vim.tbl_deep_extend("force", client.config.settings, new_settings)
          client.notify("workspace/didChangeConfiguration", { settings = client.config.settings })
        end
      end
    end
  end,
})

return M