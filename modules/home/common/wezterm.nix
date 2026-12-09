{
  ...
}:
{
  programs.wezterm = {
    enable = true;
    extraConfig = /* lua */ ''
      local wezterm = require 'wezterm'
      return {
        automatically_reload_config = true,
        enable_tab_bar = false,
        enable_kitty_keyboard = true,
        font = wezterm.font_with_fallback {
          'JetBrains Mono',
          'Noto Sans Mono CJK JP',
        },
        font_rules = {
          {
            intensity = 'Bold',
            italic = false,
            font = wezterm.font_with_fallback {
              { family = 'JetBrains Mono', weight = 'DemiBold' },
              { family = 'Noto Sans Mono CJK JP', weight = 'DemiBold' },
            },
          },
          {
            intensity = 'Bold',
            italic = true,
            font = wezterm.font_with_fallback {
              { family = 'JetBrains Mono', weight = 'DemiBold', style = 'Italic' },
              { family = 'Noto Sans Mono CJK JP', weight = 'DemiBold' },
            },
          },
          {
            intensity = 'Half',
            italic = false,
            font = wezterm.font_with_fallback {
              { family = 'JetBrains Mono', weight = 'ExtraLight' },
              { family = 'Noto Sans Mono CJK JP', weight = 'ExtraLight' },
            },
          },
          {
            intensity = 'Half',
            italic = true,
            font = wezterm.font_with_fallback {
              { family = 'JetBrains Mono', weight = 'ExtraLight', style = 'Italic' },
              { family = 'Noto Sans Mono CJK JP', weight = 'ExtraLight' },
            },
          },
        },
        keys = {
          {
            key = 'Enter',
            mods = 'ALT',
            action = wezterm.action.DisableDefaultAssignment,
          },
          {
            key = 'Tab',
            mods = 'CTRL',
            action = wezterm.action.DisableDefaultAssignment,
          },
          {
            key = 'Tab',
            mods = 'CTRL|SHIFT',
            action = wezterm.action.DisableDefaultAssignment,
          },
          {
            key = 't',
            mods = 'CTRL|SHIFT',
            action = wezterm.action.DisableDefaultAssignment,
          },
          {
            key = 't',
            mods = 'SUPER',
            action = wezterm.action.DisableDefaultAssignment,
          },
        },
      }
    '';
  };
}
