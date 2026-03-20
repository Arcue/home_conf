local wezterm = require 'wezterm'
local config = wezterm.config_builder()
local act = wezterm.action

config.mouse_bindings = {
    {
      event = { Down = { streak = 1, button = 'Right' } },
      mods = 'NONE',
      action = wezterm.action_callback(function(window, pane)
        local has_selection = window:get_selection_text_for_pane(pane) ~= ""
        if has_selection then
          window:perform_action(act.CopyTo 'ClipboardAndPrimarySelection', pane)
          window:perform_action(act.ClearSelection, pane)
        else
          window:perform_action(act.PasteFrom 'Clipboard', pane)
        end
      end),
    },
  }

local function close_tab_with_confirmation(window, pane)
  local tab = window:active_tab()
  local pane_count = #tab:panes()
  if pane_count > 1 then
    window:perform_action(act.CloseCurrentTab { confirm = true }, pane)
  else
    window:perform_action(act.CloseCurrentTab { confirm = false }, pane)
  end
end



config.color_scheme = 'Dark Violet (base16)'
config.window_background_opacity = 0.85
-- config.kde_window_background_blur = true
config.initial_rows = 45
config.initial_cols = 125
config.scrollback_lines = 3500
config.enable_scroll_bar = true
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true
config.keys = {
	{ key = 'd', mods = 'ALT', action = act.SplitHorizontal{domain = 'CurrentPaneDomain'}},
        { key = 'x', mods = 'ALT', action = act.SplitVertical{domain = 'CurrentPaneDomain'}},
	{ key = 'd', mods = 'ALT|SHIFT', action = act.CloseCurrentPane{confirm=false}},
	{ key = 's', mods = 'ALT', action = act{SpawnTab='DefaultDomain'}},
	{ key = 's', mods = 'ALT|SHIFT', action = wezterm.action_callback(close_tab_with_confirmation)},
	{ key = 'LeftArrow', mods = 'ALT', action = act.ActivateTabRelative(-1) },
	{ key = 'RightArrow', mods = 'ALT', action = act.ActivateTabRelative(1) },
        { key = 'UpArrow', mods = 'ALT', action = act.ActivatePaneDirection 'Prev' },
        { key = 'DownArrow', mods = 'ALT', action = act.ActivatePaneDirection 'Next' },
}

return config
