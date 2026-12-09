local colors = import '../Constants/Colors.libsonnet';

function(layout, isDark)
  local enter = layout.enterButton;
  local states = std.get(enter, 'states', []);
  local theme = if isDark then 'dark' else 'light';
  local disabledForeground = colors.labelColor.secondary[theme];
  local disabledBackground = colors.disabledButtonBackgroundColor[theme];
  local disabledBackgroundStyle = 'returnKeyDisabledBackgroundStyle';
  local variants = [{ when: {}, foregroundStyle: enter.foregroundStyle }] + [
    state
    for state in states
    if std.objectHas(state.when, 'returnKeyType')
  ];
  local disabledStyles = {
    [variant.foregroundStyle + 'Disabled']: layout[variant.foregroundStyle] + {
      normalColor: disabledForeground,
      highlightColor: disabledForeground,
    }
    for variant in variants
  };
  // Later states override the accent while keeping the app's return icon.
  local disabledStates = [
    {
      when: variant.when + { returnKeyEnabled: false },
      disabled: true,
      backgroundStyle: disabledBackgroundStyle,
      foregroundStyle: variant.foregroundStyle + 'Disabled',
    }
    for variant in variants
  ];
  layout + disabledStyles + {
    [disabledBackgroundStyle]: layout[enter.backgroundStyle] + {
      normalColor: disabledBackground,
      highlightColor: disabledBackground,
    },
    enterButton: enter + { states: states + disabledStates },
  }
