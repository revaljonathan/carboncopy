vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.g.colors_name = "carboncopy"

local palette = require("palette")
local cc = palette.load()
if type(cc) ~= "table" or vim.tbl_isempty(cc) then
    return
end

local hl = vim.api.nvim_set_hl

vim.api.nvim_set_hl(0, "LazyNormal", { bg = cc.darker })

hl(0, "Normal", { fg = cc.fg, bg = "NONE" })
hl(0, "NormalFloat", { fg = cc.fg, bg = cc.cursorline_bg })
hl(0, "FloatBorder", { fg = cc.telescope_border or cc.primary, bg = cc.cursorline_bg })
hl(0, "FloatTitle", { fg = cc.primary, bold = true })
hl(0, "SignColumn", { bg = "NONE" })
hl(0, "Directory", { fg = cc.tree_folder or cc.syn_func, bg = "NONE", bold = true })
hl(0, "ColorColumn", { bg = cc.cursorline_bg })
hl(0, "MatchParen", { fg = cc.primary, bold = true })

if cc.cursorline_bg then
    hl(0, "CursorLine", { bg = cc.cursorline_bg })
end
hl(0, "CursorLineNr", { fg = cc.primary, bold = true })
hl(0, "LineNr", { fg = cc.syn_comment, bg = "NONE" })

local visual_opts = { bg = cc.visual_bg or cc.darker }
if cc.visual_fg then
    visual_opts.fg = cc.visual_fg
end
hl(0, "Visual", visual_opts)
hl(0, "VisualNOS", visual_opts)

hl(0, "Search", { fg = cc.bg, bg = cc.secondary })
hl(0, "IncSearch", { fg = cc.bg, bg = cc.primary })
hl(0, "CurSearch", { fg = cc.bg, bg = cc.primary })

hl(0, "WinSeparator", { fg = cc.cursorline_bg, bg = "NONE" })
hl(0, "VertSplit", { fg = cc.cursorline_bg, bg = "NONE" })
hl(0, "StatusLine", { fg = cc.fg, bg = cc.darker })
hl(0, "StatusLineNC", { fg = cc.telescope_border, bg = cc.darker })

hl(0, "Pmenu", { bg = cc.darker, fg = cc.fg })
hl(0, "PmenuSel", { bg = cc.telescope_selection_bg or cc.cursorline_bg, fg = cc.fg })
hl(0, "PmenuSbar", { bg = cc.darker })
hl(0, "PmenuThumb", { bg = cc.secondary })

-- blink.cmp / nvim-cmp
hl(0, "BlinkCmpMenu", { bg = cc.visual_bg, fg = cc.fg })
hl(0, "BlinkCmpMenuBorder", { fg = cc.secondary, bg = cc.darker })
hl(0, "BlinkCmpMenuSelection", { bg = cc.linenr or cc.cursorline_bg, fg = cc.fg })
hl(0, "BlinkCmpLabel", { fg = cc.fg })
hl(0, "BlinkCmpLabelDeprecated", { fg = cc.cursorline_fg, strikethrough = true })
hl(0, "BlinkCmpLabelMatch", { fg = cc.primary, bold = true })
hl(0, "BlinkCmpKind", { fg = cc.secondary })
hl(0, "BlinkCmpDoc", { bg = cc.darker, fg = cc.fg })
hl(0, "BlinkCmpDocBorder", { fg = cc.secondary, bg = cc.darker })

hl(0, "CmpNormal", { link = "BlinkCmpMenu" })
hl(0, "CmpBorder", { link = "BlinkCmpMenuBorder" })
hl(0, "CmpSel", { link = "BlinkCmpMenuSelection" })
hl(0, "CmpItemAbbr", { link = "BlinkCmpLabel" })
hl(0, "CmpItemAbbrDeprecated", { link = "BlinkCmpLabelDeprecated" })
hl(0, "CmpItemAbbrMatch", { link = "BlinkCmpLabelMatch" })
hl(0, "CmpItemAbbrMatchFuzzy", { link = "BlinkCmpLabelMatch" })
hl(0, "CmpItemKind", { link = "BlinkCmpKind" })
hl(0, "CmpDoc", { link = "BlinkCmpDoc" })
hl(0, "CmpDocBorder", { link = "BlinkCmpDocBorder" })

for _, kind in ipairs({
    "Text", "Method", "Function", "Constructor", "Field", "Variable", "Class",
    "Interface", "Module", "Property", "Unit", "Value", "Enum", "Keyword",
    "Snippet", "Color", "File", "Reference", "Folder", "EnumMember",
    "Constant", "Struct", "Event", "Operator", "TypeParameter", "Copilot",
}) do
    hl(0, "BlinkCmpKind" .. kind, { link = "BlinkCmpKind" })
    hl(0, "CmpItemKind" .. kind, { link = "BlinkCmpKind" })
end


if cc.telescope_border then
    hl(0, "TelescopeBorder", { fg = cc.darker })
    hl(0, "TelescopeNormal", { bg = cc.darker })
    hl(0, "TelescopePromptNormal", { bg = "NONE" })
    hl(0, "TelescopePromptBorder", { fg = cc.telescope_prompt_border or cc.primary })
    hl(0, "TelescopePromptTitle", { fg = cc.telescope_prompt_title or cc.primary, bold = true })
    hl(0, "TelescopeSelection", { bg = cc.telescope_selection_bg, fg = cc.telescope_selection_fg })
end

if cc.tree_folder then
    hl(0, "NvimTreeFolderName", { fg = cc.tree_folder, bold = true })
    hl(0, "NvimTreeOpenedFolderName", { fg = cc.tree_folder_open or cc.tree_folder, bold = true })
    hl(0, "NvimTreeIndentMarker", { fg = cc.tree_indent_marker or cc.cursorline_bg })
    hl(0, "NvimTreeRootFolder", { fg = cc.tree_root or cc.error, bold = true })
    hl(0, "NvimTreeStatuslineNc", { fg = cc.bg, bg = cc.bg })
    hl(0, "NvimTreeStatusLine", { fg = cc.bg, bg = cc.bg })
end

if cc.darker then
    hl(0, "RenderMarkdownCode", { bg = cc.darker })
    hl(0, "RenderMarkdownCodeInline", { bg = cc.darker })
end

hl(0, "DiagnosticError", { fg = cc.error })
hl(0, "DiagnosticWarn", { fg = cc.syn_constant })
hl(0, "DiagnosticInfo", { fg = cc.syn_func })
hl(0, "DiagnosticHint", { fg = cc.secondary })
hl(0, "DiagnosticUnderlineError", { sp = cc.error, undercurl = true })
hl(0, "DiagnosticUnderlineWarn", { sp = cc.syn_constant, undercurl = true })
hl(0, "DiagnosticUnderlineInfo", { sp = cc.syn_func, undercurl = true })
hl(0, "DiagnosticUnderlineHint", { sp = cc.secondary, undercurl = true })

-- Git / Diff
hl(0, "DiffAdd", { fg = cc.syn_string or cc.branch })
hl(0, "DiffChange", { fg = cc.secondary })
hl(0, "DiffDelete", { fg = cc.error })
hl(0, "DiffText", { fg = cc.syn_func })

-- snacks
hl(0, "SnacksDashboardHeader", { fg = cc.primary, bold = true })
hl(0, "SnacksDashboardDesc", { fg = cc.fg })
hl(0, "SnacksDashboardIcon", { fg = cc.syn_constant })
hl(0, "SnacksDashboardKey", { fg = cc.syn_constant })

-- Syntax Highlighting
local c = {
    comment  = cc.syn_comment,
    constant = cc.syn_constant,
    string   = cc.syn_string,
    type     = cc.syn_type,
    variable = cc.syn_variable,
    func     = cc.syn_func,
    keyword  = cc.syn_keyword,
    operator = cc.syn_operator,
    special  = cc.syn_special,
}

local syntax_groups = {
    -- Standard Vim syntax
    Comment                    = { fg = c.comment, italic = true },
    Constant                   = { fg = c.constant },
    String                     = { fg = c.string },
    Character                  = { fg = c.string },
    Number                     = { fg = c.constant },
    Boolean                    = { fg = c.constant },
    Float                      = { fg = c.constant },
    Identifier                 = { fg = c.variable },
    Function                   = { fg = c.func },
    Statement                  = { fg = c.keyword },
    Conditional                = { fg = c.keyword },
    Repeat                     = { fg = c.keyword },
    Label                      = { fg = c.keyword },
    Operator                   = { fg = c.operator },
    Keyword                    = { fg = c.keyword },
    Exception                  = { fg = c.keyword },
    PreProc                    = { fg = c.special },
    Include                    = { fg = c.keyword },
    Define                     = { fg = c.special },
    Macro                      = { fg = c.special },
    PreCondit                  = { fg = c.special },
    Type                       = { fg = c.type },
    StorageClass               = { fg = c.keyword },
    Structure                  = { fg = c.type },
    Typedef                    = { fg = c.type },
    Special                    = { fg = c.special },
    SpecialChar                = { fg = c.special },
    Tag                        = { fg = c.func },
    Delimiter                  = { fg = c.operator },
    SpecialComment             = { fg = c.comment, italic = true },
    Debug                      = { fg = c.special },

    -- Treesitter syntax
    ["@comment"]               = { fg = c.comment, italic = true },
    ["@comment.documentation"] = { fg = c.comment, italic = true },
    ["@string"]                = { fg = c.string },
    ["@string.regex"]          = { fg = c.special },
    ["@string.escape"]         = { fg = c.special },
    ["@string.special"]        = { fg = c.special },
    ["@character"]             = { fg = c.string },
    ["@character.special"]     = { fg = c.special },
    ["@number"]                = { fg = c.constant },
    ["@number.float"]          = { fg = c.constant },
    ["@boolean"]               = { fg = c.constant },
    ["@constant"]              = { fg = c.constant },
    ["@constant.builtin"]      = { fg = c.constant },
    ["@constant.macro"]        = { fg = c.constant },
    ["@function"]              = { fg = c.func },
    ["@function.builtin"]      = { fg = c.func },
    ["@function.call"]         = { fg = c.func },
    ["@function.method"]       = { fg = c.func },
    ["@function.method.call"]  = { fg = c.func },
    ["@function.macro"]        = { fg = c.func },
    ["@constructor"]           = { fg = c.func },
    ["@keyword"]               = { fg = c.keyword },
    ["@keyword.function"]      = { fg = c.keyword },
    ["@keyword.return"]        = { fg = c.keyword },
    ["@keyword.conditional"]   = { fg = c.keyword },
    ["@keyword.repeat"]        = { fg = c.keyword },
    ["@keyword.import"]        = { fg = c.keyword },
    ["@keyword.coroutine"]     = { fg = c.keyword },
    ["@keyword.operator"]      = { fg = c.keyword },
    ["@type"]                  = { fg = c.type },
    ["@type.builtin"]          = { fg = c.type },
    ["@type.definition"]       = { fg = c.type },
    ["@type.qualifier"]        = { fg = c.keyword },
    ["@variable"]              = { fg = c.variable },
    ["@variable.builtin"]      = { fg = c.special },
    ["@variable.parameter"]    = { fg = c.variable },
    ["@variable.member"]       = { fg = c.variable },
    ["@property"]              = { fg = c.variable },
    ["@field"]                 = { fg = c.variable },
    ["@operator"]              = { fg = c.operator },
    ["@punctuation.delimiter"] = { fg = c.operator },
    ["@punctuation.bracket"]   = { fg = c.operator },
    ["@punctuation.special"]   = { fg = c.special },
    ["@tag"]                   = { fg = c.func },
    ["@tag.attribute"]         = { fg = c.type },
    ["@tag.delimiter"]         = { fg = c.operator },
}

for name, opts in pairs(syntax_groups) do
    hl(0, name, opts)
end

_G.reload_colorscheme = function()
    package.loaded["carboncopy"] = nil
    package.loaded["palette"] = nil
    pcall(dofile, vim.fn.stdpath("config") .. "/plugin/colors.lua")
    if _G.reload_plugin_colors then
        pcall(_G.reload_plugin_colors)
    end
end

vim.api.nvim_create_user_command("ColorschemeReload", function()
    _G.reload_colorscheme()
    vim.notify("Colorscheme reloaded", vim.log.levels.INFO)
end, { desc = "Reload colagen/carboncopy colorscheme" })

if not _G._colagen_watcher_started then
    _G._colagen_watcher_started = true
    local uv = vim.uv or vim.loop
    local watch_dir = vim.fn.fnamemodify(palette.generated_path, ":h")
    local target_name = vim.fn.fnamemodify(palette.generated_path, ":t")

    if uv and uv.fs_stat(watch_dir) then
        local watcher = uv.new_fs_event()
        local timer = uv.new_timer()

        if watcher and timer then
            watcher:start(watch_dir, {}, function(err, filename)
                if err then
                    return
                end
                if filename and filename ~= target_name then
                    return
                end
                timer:stop()
                timer:start(80, 0, vim.schedule_wrap(function()
                    _G.reload_colorscheme()
                end))
            end)

            vim.api.nvim_create_autocmd("VimLeavePre", {
                once = true,
                callback = function()
                    timer:stop()
                    timer:close()
                    watcher:stop()
                    watcher:close()
                end,
            })
        end
    end
end
