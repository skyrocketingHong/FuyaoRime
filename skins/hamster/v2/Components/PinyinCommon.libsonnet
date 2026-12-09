/**
 * PinyinCommon.libsonnet
 * 拼音键盘（iPhone / iPad）公共模块。
 *
 * 职责：集中维护两端拼音键盘「共用」的部分，避免 iPhonePinyin / iPadPinyin
 *       两份文件重复定义。
 *
 * 收录内容：
 *   1. 下滑功能的虚拟按键定义（复制 / 粘贴 / Tab），仅用于生成徽标与滑动提示文本；
 *   2. holdGridFor —— 查询按键的长按变体网格样式名；
 *   3. swipeDownSymbolButton —— 从字母键下滑动作自动派生符号虚拟按键；
 *   4. asciiModeForegroundStyles —— 中英切换键两种状态的前景样式。
 *
 * 设备「专属」的部分（徽标位置参数、hintStyle、装配函数 newLetterButton）
 * 因 iPhone / iPad 字号与布局不同，仍保留在各自的键盘组件文件中。
 */

local colors = import '../Constants/Colors.libsonnet';
local fonts = import '../Constants/Fonts.libsonnet';
local holdSymbols = import '../Constants/HoldSymbols.libsonnet';
local symbols = import 'Symbols.libsonnet';
local utils = import 'Utils.libsonnet';

// ── 下滑功能的虚拟按键定义 ───────────────────────────────────
// 仅用于生成徽标与滑动提示文本，不出现在键盘布局中。
local copySwipeDownButton = { name: 'copyShortcutButton', params: { text: '复制', fontSize: fonts.hintTextChineseFontSize } };
local pasteSwipeDownButton = { name: 'pasteShortcutButton', params: { text: '粘贴', fontSize: fonts.hintTextChineseFontSize } };
local tabSwipeDownButton = { name: 'tabSwipeDownButton', params: { text: '⇥' } };

// ── 长按网格查询 ─────────────────────────────────────────────
// 获取按键的长按变体网格样式名（hintSymbolsGridStyle），无变体则返回空对象。
local holdGridFor(btnName) =
  local g = holdSymbols.gridStyleName(btnName);
  if g != null then { hintSymbolsGridStyle: g } else {};

// ── 下滑符号派生 ─────────────────────────────────────────────
// 从字母键的 swipeDownAction { symbol } 自动派生下滑符号的虚拟按键定义
// （仅用于生成底部徽标与下滑提示样式，符号只在此处定义一次，避免重复）。
local swipeDownSymbolButton(btn) =
  if std.objectHas(btn.params, 'swipeDownAction') && std.objectHas(btn.params.swipeDownAction, 'symbol') then
    {
      name: btn.name + 'SwipeDownSymbolButton',
      params: { text: btn.params.swipeDownAction.symbol },
    }
  else
    null;

// 中英切换状态共用颜色、字号和字重。
local asciiModeForegroundStyles(isDark) =
  local style(text) = utils.newTextStyle({
    normalColor: colors.systemButtonForegroundColor,
    highlightColor: colors.systemButtonHighlightedForegroundColor,
    fontSize: 24,
    fontWeight: 'regular',
    text: text,
  }, isDark);
  {
    asciiModeIsTrueForegroundStyle: style(symbols.latin),
    asciiModeIsFalseForegroundStyle: style(symbols.chinese),
  };

{
  copySwipeDownButton: copySwipeDownButton,
  pasteSwipeDownButton: pasteSwipeDownButton,
  tabSwipeDownButton: tabSwipeDownButton,
  holdGridFor: holdGridFor,
  swipeDownSymbolButton: swipeDownSymbolButton,
  asciiModeForegroundStyles: asciiModeForegroundStyles,
}
