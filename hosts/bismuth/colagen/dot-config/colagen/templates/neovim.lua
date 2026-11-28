local M                   = {}

M.bg                      = "{{ .colors.base.hex }}"
M.fg                      = "{{ .colors.fg.hex }}"

M.primary                 = "{{ .colors.primary.hex }}"
M.secondary               = "{{ .colors.special.hex }}"
M.tertiary                = "{{ .colors.tertiary.hex }}"
M.error                   = "{{ .colors.error.hex }}"

M.cursorline_bg           = "{{ .colors.elevated.hex }}"
M.darker                  = "{{ .colors.surface.hex }}"
M.cursorline_fg           = "{{ .colors.dim.hex }}"

M.linenr                  = "{{ .colors.border_base.hex }}"

M.visual_bg               = "{{ .colors.elevated.hex }}"
M.visual_fg               = "{{ .colors.fg.hex }}"

M.telescope_border        = "{{ .colors.elevated.hex }}"
M.telescope_prompt_border = "{{ .colors.secondary.hex }}"
M.telescope_prompt_title  = "{{ .colors.secondary.hex }}"
M.telescope_selection_bg  = "{{ .colors.elevated.hex }}"
M.telescope_selection_fg  = "{{ .colors.fg.hex }}"

M.tree_folder             = "{{ .colors.secondary.hex }}"
M.tree_folder_open        = "{{ .colors.tertiary.hex }}"
M.tree_indent_marker      = "{{ .colors.border_base.hex }}"
M.tree_root               = "{{ .colors.special.hex }}"

M.branch                  = "{{ .colors.success.hex }}"

M.syn_keyword             = "{{ .colors.tertiary.hex }}"
M.syn_func                = "{{ .colors.secondary.hex }}"
M.syn_string              = "{{ .colors.success.hex }}"
M.syn_type                = "{{ .colors.primary.hex }}"
M.syn_constant            = "{{ .colors.warning.hex }}"
M.syn_comment             = "{{ .colors.border_surface.hex }}"
M.syn_variable            = "{{ .colors.fg.hex }}"
M.syn_operator            = "{{ .colors.special.hex }}"
M.syn_special             = "{{ .colors.primary.hex }}"

return M
