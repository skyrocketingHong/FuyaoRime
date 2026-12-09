local iPadPinyin = import 'Components/iPadPinyin.libsonnet';
local iPhonePinyin = import 'Components/iPhonePinyin.libsonnet';
local portraitNumeric = import 'Components/PortraitNumeric.libsonnet';
local landscapeNumeric = import 'Components/LandscapeNumeric.libsonnet';
local symbolic = import 'Components/Symbolic.libsonnet';
local returnKey = import 'Components/ReturnKey.libsonnet';
local symbols = import 'Components/Symbols.libsonnet';

local keyboards = {
  pinyin(isDark, isPortrait, isPad):
    if isPad then iPadPinyin.new(isDark, isPortrait)
    else iPhonePinyin.new(isDark, isPortrait, addSemicolon=false),
  numeric(isDark, isPortrait, isPad):
    if isPortrait then portraitNumeric.new(isDark, isPortrait, isPad)
    else landscapeNumeric.new(isDark, isPortrait, isPad),
  symbolic(isDark, isPortrait, isPad):
    symbolic.new(isDark, isPortrait, isPad),
};

local devices = ['phone', 'pad'];
local directions = ['portrait', 'landscape'];
local capitalize(text) = std.asciiUpper(text[0]) + text[1:];

local layoutName(kind, device, direction) =
  (if device == 'pad' then 'iPad' + capitalize(kind) else kind) + capitalize(direction);

local config = {
  schemaVersion: 2,
  name: 'FuyaoKey (v2)',
  author: '扶摇skyrocketing (https://github.com/skyrocketingHong)',
  fontFace: symbols.fontFace,
} + {
  [kind]: {
    [device]: {
      [direction]: layoutName(kind, device, direction)
      for direction in directions
    } + (if device == 'pad' then { floating: layoutName(kind, 'phone', 'portrait') } else {})
    for device in devices
  }
  for kind in std.objectFields(keyboards)
};

{
  'config.yaml': std.manifestYamlDoc(config, quote_keys=false),
} + {
  // 键盘文件采用 YAML 兼容的 JSON 语法，避免大量按键样式增加导出耗时。
  [theme + '/' + layoutName(kind, device, direction) + '.yaml']:
    local isDark = theme == 'dark';
    local layout = keyboards[kind](isDark, direction == 'portrait', device == 'pad');
    std.toString(returnKey(layout, isDark))
  for theme in ['light', 'dark']
  for kind in std.objectFields(keyboards)
  for device in devices
  for direction in directions
}
