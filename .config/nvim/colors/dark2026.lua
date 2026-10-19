-- 2026 Dark: Neovim port of the VS Code "2026 Dark" theme
-- Install: ~/.config/nvim/colors/2026-dark.lua
-- Use:     :colorscheme 2026-dark
--
-- Note on the mappings: the VS Code theme does `"include": "./dark_modern.json"`,
-- so any scope it does not override is colored by Dark+ / Dark Visual Studio
-- (control keywords purple, types teal, numbers pale green, operators light gray,
-- constant.language blue, and so on). VS Code also picks the most specific
-- matching scope, so e.g. `keyword.control` beats the theme's own `keyword`.
-- Those inherited colors are applied below.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "2026-dark"

local c = {
  -- surfaces
  bg = "#121314",
  bg_alt = "#191A1B",
  bg_float = "#202122",
  bg_hl = "#242526",
  bg_sel_item = "#353637",
  border = "#2A2B2C",
  border_input = "#333536",

  -- foregrounds
  fg = "#BBBEBF", -- editor.foreground, also punctuation
  fg_ui = "#bfbfbf",
  fg_code = "#c9d1d9", -- variables, parameters, properties
  muted = "#8C8C8C",
  dim = "#555555",
  line_nr = "#858889",
  white = "#FFFFFF",

  -- accents
  accent = "#3994BC",
  accent_btn = "#297AA0",
  link = "#48A0C7",

  -- syntax: from the theme file itself
  comment = "#8b949e",
  red = "#ff7b72", -- keyword, storage.type (void, int, class, def, const in JS)
  blue = "#79c0ff", -- constants, this/self, support.*
  orange = "#ffa657",
  purple = "#d2a8ff", -- functions
  green = "#7ee787", -- tags, json keys, markdown quotes
  string = "#a5d6ff",
  invalid = "#ffa198",

  -- syntax: inherited from Dark+ / Dark VS
  ctrl = "#C586C0", -- keyword.control (if, for, return, #include, using)
  kw_blue = "#569cd6", -- constant.language, storage.modifier, word operators
  teal = "#4EC9B0", -- types, classes, namespaces
  number = "#b5cea8",
  operator = "#d4d4d4",
  escape = "#d7ba7d",
  builtin_fn = "#DCDCAA", -- support.function
  attr_name = "#9cdcfe", -- html attributes, css properties
  tag_punct = "#808080",
  label = "#C8C8C8",

  -- Set this to c.blue if you want variables in #79c0ff. In the VS Code
  -- reference they render as #c9d1d9.
  variable = "#c9d1d9",

  -- diagnostics
  error = "#f48771",
  warn = "#e5ba7d",
  info = "#3a94bc",
  hint = "#8C8C8C",
  error_bg = "#3A1D1D",
  warn_bg = "#352A05",
  info_bg = "#1E3A47",

  -- git / diff
  git_add = "#73c991",
  git_mod = "#e5ba7d",
  git_del = "#f48771",
  diff_add_bg = "#17231a",
  diff_del_bg = "#2e1919",
  diff_change_bg = "#1e3a47",
  diff_del_text = "#562f2d",
  diff_change_text = "#2a5a73",

  -- selections (VS Code alpha values pre-blended onto editor.background)
  visual = "#245c73",
  search = "#1e4352",
  incsearch = "#276782",
  word_hl = "#192d36",
  word_hl_strong = "#1d3d4b",
  match_paren = "#1f3e4c",
  nontext = "#373838",
  indent = "#343536",
  indent_active = "#838485",

  -- bracket pair colorization (VS Code defaults)
  bracket1 = "#FFD700",
  bracket2 = "#DA70D6",
  bracket3 = "#179FFF",

  -- charts (used for terminal ANSI colors)
  chart_blue = "#57A3F8",
  chart_red = "#EF8773",
  chart_yellow = "#E0B97F",
  chart_green = "#86CF86",
  chart_purple = "#AD80D7",
}

local groups = {
  -- Editor UI
  Normal = { fg = c.fg, bg = c.bg },
  NormalNC = { fg = c.fg, bg = c.bg },
  NormalFloat = { fg = c.fg_ui, bg = c.bg_float },
  FloatBorder = { fg = c.border, bg = c.bg_float },
  FloatTitle = { fg = c.fg_ui, bg = c.bg_float, bold = true },
  Cursor = { fg = c.bg, bg = c.fg },
  lCursor = { link = "Cursor" },
  CursorIM = { link = "Cursor" },
  TermCursor = { link = "Cursor" },
  CursorLine = { bg = c.bg_hl },
  CursorColumn = { bg = c.bg_hl },
  ColorColumn = { bg = c.bg_alt },
  LineNr = { fg = c.line_nr },
  CursorLineNr = { fg = c.fg, bold = true },
  SignColumn = { fg = c.line_nr, bg = c.bg },
  FoldColumn = { fg = c.muted, bg = c.bg },
  Folded = { fg = c.muted, bg = c.bg_float },
  EndOfBuffer = { fg = c.bg },
  NonText = { fg = c.nontext },
  Whitespace = { fg = c.nontext },
  SpecialKey = { fg = c.nontext },
  Conceal = { fg = c.muted },
  WinSeparator = { fg = c.border, bg = c.bg },
  VertSplit = { link = "WinSeparator" },
  Visual = { bg = c.visual },
  VisualNOS = { bg = c.visual },
  Search = { bg = c.search },
  CurSearch = { fg = c.white, bg = c.incsearch },
  IncSearch = { fg = c.white, bg = c.incsearch },
  Substitute = { fg = c.white, bg = c.incsearch },
  MatchParen = { bg = c.match_paren, underline = true },
  QuickFixLine = { bg = c.bg_hl },
  Directory = { fg = c.link },
  Title = { fg = c.blue, bold = true },
  Question = { fg = c.green },
  ErrorMsg = { fg = c.error },
  WarningMsg = { fg = c.warn },
  MoreMsg = { fg = c.link },
  ModeMsg = { fg = c.fg_ui },
  MsgArea = { fg = c.fg_ui },
  WildMenu = { fg = c.white, bg = c.accent_btn },
  Underlined = { fg = c.link, underline = true },

  -- Popup menu
  Pmenu = { fg = c.fg_ui, bg = c.bg_float },
  PmenuSel = { fg = c.fg_ui, bg = c.bg_sel_item },
  PmenuSbar = { bg = c.bg_float },
  PmenuThumb = { bg = c.muted },
  PmenuKind = { fg = c.teal, bg = c.bg_float },
  PmenuKindSel = { fg = c.teal, bg = c.bg_sel_item },
  PmenuExtra = { fg = c.muted, bg = c.bg_float },
  PmenuExtraSel = { fg = c.muted, bg = c.bg_sel_item },

  -- Statusline / tabline / winbar
  StatusLine = { fg = c.muted, bg = c.bg_alt },
  StatusLineNC = { fg = c.dim, bg = c.bg },
  StatusLineTerm = { link = "StatusLine" },
  StatusLineTermNC = { link = "StatusLineNC" },
  TabLine = { fg = c.muted, bg = c.bg_alt },
  TabLineSel = { fg = c.fg_ui, bg = c.bg },
  TabLineFill = { bg = c.bg_alt },
  WinBar = { fg = c.muted, bg = c.bg },
  WinBarNC = { fg = c.dim, bg = c.bg },

  -- Diff
  DiffAdd = { bg = c.diff_add_bg },
  DiffDelete = { fg = c.diff_del_text, bg = c.diff_del_bg },
  DiffChange = { bg = c.diff_change_bg },
  DiffText = { bg = c.diff_change_text },
  Added = { fg = c.git_add },
  Changed = { fg = c.git_mod },
  Removed = { fg = c.git_del },

  -- Spell
  SpellBad = { undercurl = true, sp = c.error },
  SpellCap = { undercurl = true, sp = c.warn },
  SpellLocal = { undercurl = true, sp = c.info },
  SpellRare = { undercurl = true, sp = c.info },

  -- Diagnostics
  DiagnosticError = { fg = c.error },
  DiagnosticWarn = { fg = c.warn },
  DiagnosticInfo = { fg = c.info },
  DiagnosticHint = { fg = c.hint },
  DiagnosticOk = { fg = c.git_add },
  DiagnosticVirtualTextError = { fg = c.error, bg = c.error_bg },
  DiagnosticVirtualTextWarn = { fg = c.warn, bg = c.warn_bg },
  DiagnosticVirtualTextInfo = { fg = c.info, bg = c.info_bg },
  DiagnosticVirtualTextHint = { fg = c.hint },
  DiagnosticUnderlineError = { undercurl = true, sp = c.error },
  DiagnosticUnderlineWarn = { undercurl = true, sp = c.warn },
  DiagnosticUnderlineInfo = { undercurl = true, sp = c.info },
  DiagnosticUnderlineHint = { undercurl = true, sp = c.hint },
  DiagnosticUnnecessary = { fg = c.dim },
  DiagnosticDeprecated = { strikethrough = true },

  -- LSP
  LspReferenceText = { bg = c.word_hl },
  LspReferenceRead = { bg = c.word_hl },
  LspReferenceWrite = { bg = c.word_hl_strong },
  LspSignatureActiveParameter = { fg = c.orange, bold = true },
  LspCodeLens = { fg = c.muted },
  LspInlayHint = { fg = c.muted, bg = c.bg_alt },

  -- Legacy (regex) syntax groups. These are what you see when treesitter is
  -- not attached to the buffer, so they follow the same VS Code resolution.
  Comment = { fg = c.comment },
  Constant = { fg = c.kw_blue }, -- true/false/NULL/nullptr
  String = { fg = c.string },
  Character = { fg = c.string },
  Number = { fg = c.number },
  Boolean = { fg = c.kw_blue },
  Float = { fg = c.number },
  Identifier = { fg = c.variable },
  Function = { fg = c.purple },
  Statement = { fg = c.ctrl }, -- return, break, using, new, delete
  Conditional = { fg = c.ctrl },
  Repeat = { fg = c.ctrl },
  Label = { fg = c.ctrl },
  Exception = { fg = c.ctrl },
  Operator = { fg = c.operator },
  Keyword = { fg = c.red },
  PreProc = { fg = c.ctrl },
  Include = { fg = c.ctrl },
  Define = { fg = c.ctrl },
  Macro = { fg = c.ctrl },
  PreCondit = { fg = c.ctrl },
  Type = { fg = c.red }, -- int, void, long: storage.type in C-family
  StorageClass = { fg = c.kw_blue }, -- const, static, extern
  Structure = { fg = c.red }, -- namespace, class, struct, template
  Typedef = { fg = c.red },
  Special = { fg = c.blue },
  SpecialChar = { fg = c.escape },
  Tag = { fg = c.green },
  Delimiter = { fg = c.fg },
  SpecialComment = { fg = c.comment },
  Debug = { fg = c.red },
  Ignore = { fg = c.dim },
  Error = { fg = c.invalid, italic = true },
  Todo = { fg = c.orange, bold = true },

  -- Treesitter: variables and members
  ["@variable"] = { fg = c.variable },
  ["@variable.builtin"] = { fg = c.blue }, -- this, self
  ["@variable.parameter"] = { fg = c.fg_code },
  ["@variable.member"] = { fg = c.fg_code },
  ["@property"] = { fg = c.fg_code },
  ["@property.css"] = { fg = c.attr_name },
  ["@property.scss"] = { fg = c.attr_name },
  ["@property.json"] = { fg = c.green },
  ["@property.jsonc"] = { fg = c.green },
  ["@label.json"] = { fg = c.green },

  -- Treesitter: constants and literals
  ["@constant"] = { fg = c.blue },
  ["@constant.builtin"] = { fg = c.kw_blue }, -- nullptr, NULL, None, nil
  ["@constant.macro"] = { fg = c.kw_blue },
  ["@boolean"] = { fg = c.kw_blue },
  ["@number"] = { fg = c.number },
  ["@number.float"] = { fg = c.number },
  ["@string"] = { fg = c.string },
  ["@string.documentation"] = { fg = c.comment },
  ["@string.regexp"] = { fg = c.string },
  ["@string.escape"] = { fg = c.escape },
  ["@string.special"] = { fg = c.string },
  ["@string.special.url"] = { fg = c.string, underline = true },
  ["@character"] = { fg = c.string },
  ["@character.special"] = { fg = c.escape },

  -- Treesitter: types and namespaces
  ["@module"] = { fg = c.teal },
  ["@module.builtin"] = { fg = c.teal },
  ["@type"] = { fg = c.teal },
  ["@type.builtin"] = { fg = c.red }, -- void, int, long (C-family)
  ["@type.definition"] = { fg = c.teal },
  ["@constructor"] = { fg = c.teal },
  ["@attribute"] = { fg = c.purple },
  ["@attribute.builtin"] = { fg = c.purple },
  ["@label"] = { fg = c.label },
  -- languages whose primitive types are teal in Dark+
  ["@type.builtin.typescript"] = { fg = c.teal },
  ["@type.builtin.tsx"] = { fg = c.teal },
  ["@type.builtin.go"] = { fg = c.teal },
  ["@type.builtin.java"] = { fg = c.teal },
  ["@type.builtin.python"] = { fg = c.teal },

  -- Treesitter: functions
  ["@function"] = { fg = c.purple },
  ["@function.call"] = { fg = c.purple },
  ["@function.method"] = { fg = c.purple },
  ["@function.method.call"] = { fg = c.purple },
  ["@function.builtin"] = { fg = c.builtin_fn },
  ["@function.macro"] = { fg = c.kw_blue },

  -- Treesitter: keywords
  ["@keyword"] = { fg = c.red },
  ["@keyword.function"] = { fg = c.red },
  ["@keyword.type"] = { fg = c.red }, -- class, struct, enum, namespace
  ["@keyword.modifier"] = { fg = c.kw_blue }, -- const, static, constexpr
  ["@keyword.operator"] = { fg = c.kw_blue }, -- sizeof, and, or, not
  ["@keyword.storage"] = { fg = c.kw_blue },
  ["@keyword.conditional"] = { fg = c.ctrl },
  ["@keyword.repeat"] = { fg = c.ctrl },
  ["@keyword.return"] = { fg = c.ctrl },
  ["@keyword.exception"] = { fg = c.ctrl },
  ["@keyword.import"] = { fg = c.ctrl }, -- #include, import, from
  ["@keyword.directive"] = { fg = c.ctrl },
  ["@keyword.directive.define"] = { fg = c.ctrl },
  ["@keyword.coroutine"] = { fg = c.ctrl },
  ["@operator"] = { fg = c.operator },

  -- Treesitter: punctuation
  ["@punctuation"] = { fg = c.fg },
  ["@punctuation.delimiter"] = { fg = c.fg },
  ["@punctuation.bracket"] = { fg = c.fg },
  ["@punctuation.special"] = { fg = c.kw_blue },

  -- Treesitter: comments
  ["@comment"] = { fg = c.comment },
  ["@comment.documentation"] = { fg = c.comment },
  ["@comment.error"] = { fg = c.error, bold = true },
  ["@comment.warning"] = { fg = c.warn, bold = true },
  ["@comment.todo"] = { fg = c.orange, bold = true },
  ["@comment.note"] = { fg = c.link, bold = true },

  -- Treesitter: tags
  ["@tag"] = { fg = c.green },
  ["@tag.builtin"] = { fg = c.green },
  ["@tag.attribute"] = { fg = c.attr_name },
  ["@tag.delimiter"] = { fg = c.tag_punct },

  -- Markup (markdown etc.)
  ["@markup"] = { fg = c.fg_code },
  ["@markup.heading"] = { fg = c.blue, bold = true },
  ["@markup.strong"] = { fg = c.fg_code, bold = true },
  ["@markup.italic"] = { fg = c.fg_code, italic = true },
  ["@markup.strikethrough"] = { strikethrough = true },
  ["@markup.underline"] = { underline = true },
  ["@markup.quote"] = { fg = c.green },
  ["@markup.math"] = { fg = c.blue },
  ["@markup.link"] = { fg = c.string },
  ["@markup.link.label"] = { fg = c.string },
  ["@markup.link.url"] = { fg = c.string, underline = true },
  ["@markup.raw"] = { fg = c.blue },
  ["@markup.raw.block"] = { fg = c.blue },
  ["@markup.list"] = { fg = c.orange },
  ["@markup.list.checked"] = { fg = c.green },
  ["@markup.list.unchecked"] = { fg = c.muted },
  ["@diff.plus"] = { fg = c.green },
  ["@diff.minus"] = { fg = c.invalid },
  ["@diff.delta"] = { fg = c.orange },

  -- LSP semantic tokens (clangd, tsserver, pyright, ...)
  ["@lsp.type.namespace"] = { link = "@module" },
  ["@lsp.type.class"] = { link = "@type" },
  ["@lsp.type.enum"] = { link = "@type" },
  ["@lsp.type.interface"] = { link = "@type" },
  ["@lsp.type.struct"] = { link = "@type" },
  ["@lsp.type.type"] = { link = "@type" },
  ["@lsp.type.typeParameter"] = { link = "@type" },
  ["@lsp.type.function"] = { link = "@function" },
  ["@lsp.type.method"] = { link = "@function.method" },
  ["@lsp.type.macro"] = { link = "@function.macro" },
  ["@lsp.type.decorator"] = { link = "@attribute" },
  ["@lsp.type.variable"] = { link = "@variable" },
  ["@lsp.type.parameter"] = { link = "@variable.parameter" },
  ["@lsp.type.property"] = { link = "@property" },
  ["@lsp.type.enumMember"] = { link = "@constant" },
  -- clangd tags every operator, so leave the group empty and let treesitter
  -- color them. Overloaded ones (`cin >> x`) are colored below by the
  -- LspTokenUpdate handler.
  ["@lsp.type.operator"] = {},
  ["@operator.overloaded"] = { fg = c.purple },
  -- nvim links "defaultLibrary" symbols to the builtin colors, but VS Code's C++
  -- support does not, so std functions and cin/cout stay normal in C and C++.
  ["@lsp.typemod.function.defaultLibrary.c"] = { link = "@function" },
  ["@lsp.typemod.function.defaultLibrary.cpp"] = { link = "@function" },
  ["@lsp.typemod.variable.defaultLibrary.c"] = { link = "@variable" },
  ["@lsp.typemod.variable.defaultLibrary.cpp"] = { link = "@variable" },

  -- Bracket pair colorization (rainbow-delimiters.nvim).
  -- To match VS Code, use this in your rainbow-delimiters setup:
  --   highlight = { "RainbowDelimiterYellow", "RainbowDelimiterViolet", "RainbowDelimiterBlue" }
  RainbowDelimiterYellow = { fg = c.bracket1 },
  RainbowDelimiterViolet = { fg = c.bracket2 },
  RainbowDelimiterBlue = { fg = c.bracket3 },
  RainbowDelimiterRed = { fg = c.bracket1 },
  RainbowDelimiterOrange = { fg = c.bracket2 },
  RainbowDelimiterGreen = { fg = c.bracket3 },
  RainbowDelimiterCyan = { fg = c.bracket1 },

  -- gitsigns
  GitSignsAdd = { fg = c.git_add },
  GitSignsChange = { fg = c.git_mod },
  GitSignsDelete = { fg = c.git_del },
  GitSignsAddNr = { fg = c.git_add },
  GitSignsChangeNr = { fg = c.git_mod },
  GitSignsDeleteNr = { fg = c.git_del },
  GitSignsCurrentLineBlame = { fg = c.dim },

  -- indent-blankline
  IblIndent = { fg = c.indent },
  IblScope = { fg = c.indent_active },
  IndentBlanklineChar = { fg = c.indent },

  -- telescope
  TelescopeNormal = { fg = c.fg_ui, bg = c.bg_float },
  TelescopeBorder = { fg = c.border, bg = c.bg_float },
  TelescopeTitle = { fg = c.fg_ui, bold = true },
  TelescopePromptNormal = { fg = c.fg_ui, bg = c.bg_alt },
  TelescopePromptBorder = { fg = c.border_input, bg = c.bg_alt },
  TelescopePromptPrefix = { fg = c.accent },
  TelescopeSelection = { fg = c.white, bg = c.accent_btn },
  TelescopeMatching = { fg = c.blue, bold = true },
  TelescopeResultsNormal = { fg = c.fg_ui, bg = c.bg_float },
  TelescopePreviewNormal = { fg = c.fg, bg = c.bg },

  -- nvim-cmp
  CmpItemAbbr = { fg = c.fg_ui },
  CmpItemAbbrMatch = { fg = c.blue, bold = true },
  CmpItemAbbrMatchFuzzy = { fg = c.blue, bold = true },
  CmpItemAbbrDeprecated = { fg = c.dim, strikethrough = true },
  CmpItemMenu = { fg = c.muted },
  CmpItemKind = { fg = c.teal },

  -- blink.cmp
  BlinkCmpMenu = { fg = c.fg_ui, bg = c.bg_float },
  BlinkCmpMenuBorder = { fg = c.border, bg = c.bg_float },
  BlinkCmpMenuSelection = { bg = c.bg_sel_item },
  BlinkCmpLabelMatch = { fg = c.blue, bold = true },
  BlinkCmpLabelDeprecated = { fg = c.dim, strikethrough = true },
  BlinkCmpDoc = { fg = c.fg_ui, bg = c.bg_float },
  BlinkCmpDocBorder = { fg = c.border, bg = c.bg_float },

  -- nvim-tree / neo-tree
  NvimTreeNormal = { fg = c.fg_ui, bg = c.bg_alt },
  NvimTreeNormalNC = { fg = c.fg_ui, bg = c.bg_alt },
  NvimTreeWinSeparator = { fg = c.border, bg = c.bg_alt },
  NvimTreeFolderName = { fg = c.fg_ui },
  NvimTreeFolderIcon = { fg = c.link },
  NvimTreeOpenedFolderName = { fg = c.fg_ui, bold = true },
  NvimTreeRootFolder = { fg = c.fg_ui, bold = true },
  NvimTreeGitDirty = { fg = c.git_mod },
  NvimTreeGitNew = { fg = c.git_add },
  NvimTreeGitDeleted = { fg = c.git_del },
  NeoTreeNormal = { fg = c.fg_ui, bg = c.bg_alt },
  NeoTreeNormalNC = { fg = c.fg_ui, bg = c.bg_alt },
  NeoTreeWinSeparator = { fg = c.border, bg = c.bg_alt },
  NeoTreeGitModified = { fg = c.git_mod },
  NeoTreeGitAdded = { fg = c.git_add },
  NeoTreeGitDeleted = { fg = c.git_del },
  NeoTreeGitUntracked = { fg = c.git_add },
  NeoTreeGitIgnored = { fg = c.muted },

  -- which-key
  WhichKey = { fg = c.blue },
  WhichKeyGroup = { fg = c.orange },
  WhichKeyDesc = { fg = c.fg_ui },
  WhichKeySeparator = { fg = c.muted },
  WhichKeyFloat = { bg = c.bg_float },
}

for group, opts in pairs(groups) do
  vim.api.nvim_set_hl(0, group, opts)
end

-- VS Code colors overloaded operators (`cin >> x`, `cout << y`) like functions.
-- clangd marks them with the `userDefined` modifier, but also marks `[` and `]`
-- of vec[i] that way, so skip brackets.
vim.api.nvim_create_autocmd("LspTokenUpdate", {
  group = vim.api.nvim_create_augroup("2026DarkOverloadedOperators", { clear = true }),
  callback = function(args)
    if vim.g.colors_name ~= "2026-dark" then
      return
    end
    local token = args.data.token
    if token.type ~= "operator" or not token.modifiers.userDefined then
      return
    end
    local text = vim.api.nvim_buf_get_text(args.buf, token.line, token.start_col, token.line, token.end_col, {})[1]
    if text == "[" or text == "]" or text == "(" or text == ")" then
      return
    end
    vim.lsp.semantic_tokens.highlight_token(token, args.buf, args.data.client_id, "@operator.overloaded")
  end,
})

-- Terminal colors (ANSI palette built from the theme's chart colors)
vim.g.terminal_color_0 = c.bg_alt
vim.g.terminal_color_1 = c.chart_red
vim.g.terminal_color_2 = c.chart_green
vim.g.terminal_color_3 = c.chart_yellow
vim.g.terminal_color_4 = c.chart_blue
vim.g.terminal_color_5 = c.chart_purple
vim.g.terminal_color_6 = c.link
vim.g.terminal_color_7 = c.fg_ui
vim.g.terminal_color_8 = c.dim
vim.g.terminal_color_9 = c.error
vim.g.terminal_color_10 = c.git_add
vim.g.terminal_color_11 = c.warn
vim.g.terminal_color_12 = c.blue
vim.g.terminal_color_13 = c.purple
vim.g.terminal_color_14 = c.string
vim.g.terminal_color_15 = c.white
