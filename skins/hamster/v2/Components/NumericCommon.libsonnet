/**
 * NumericCommon.libsonnet
 * 数字键盘（9 键）公共模块。
 *
 * 职责：集中维护 iPhone / iPad、竖屏 / 横屏数字键盘「共用」的部分，
 *       避免 PortraitNumeric / LandscapeNumeric 两份文件重复定义。
 *
 * 收录内容：
 *   1. 布局占比样式（VStack / HStack 的宽高占比）；
 *   2. 数字键上下滑徽标的位置与字号参数；
 *   3. 数字键上滑对应的大写汉字数字表；
 *   4. 数字键装配函数 numberKeyWithSwipes（上滑大写、下滑全角、双徽标、长按网格）。
 *
 * 设备 / 方向「专属」的部分（如横屏的 halfVStackStyle、左右分栏布局）
 * 仍保留在各自的键盘组件文件中。
 */

local fonts = import '../Constants/Fonts.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local holdSymbols = import '../Constants/HoldSymbols.libsonnet';

// ── 布局占比样式 ─────────────────────────────────────────────
// 每个样式为 { name, style } 结构：name 供 keyboardLayout 引用，
// style 为需注入到键盘顶层的样式定义（键名 = name）。

// 窄列 VStack 宽度占比（放置符号列表 / 返回键 / 功能列）
local narrowVStackStyle = {
  name: 'narrowVStackStyle',
  style: {
    ['narrowVStackStyle']: {
      size: { width: { percentage: 0.17 } },
    },
  },
};

// 宽列 VStack 宽度占比（放置 3/6/9/空格一列）
local wideVStackStyle = {
  name: 'wideVStackStyle',
  style: {
    ['wideVStackStyle']: {
      size: { width: { percentage: 0.22 } },
    },
  },
};

// 中间 2、3 列合并区域宽度占比（1/4/7 与 2/5/8 两列 + 0 键）
local col23CombinedStyle = {
  name: 'col23CombinedStyle',
  style: {
    ['col23CombinedStyle']: {
      size: { width: { percentage: 0.44 } },
    },
  },
};

// 上部 3/4 高度占比（数字 1-9 九宫格区，下部 1/4 留给 0 键行）
local top75HStackStyle = {
  name: 'top75HStackStyle',
  style: {
    ['top75HStackStyle']: {
      size: { height: '3/4' },
    },
  },
};

// ── 数字键徽标参数 ───────────────────────────────────────────
// 上滑徽标：数字键顶部附带的符号（大写汉字数字）
local topBadgeLabelUpParams = {
  center: {
    y: 0.2,
  },
  fontSize: fonts.iPhone.button.doubleLabelSmallFontSize,
};

// 底部徽标：展示下滑输入的全角数字
local bottomBadgeLabelDownParams = {
  center: {
    y: 0.8,
  },
  fontSize: fonts.badgeTextChineseFontSize,
};

// ── 大写汉字数字表 ───────────────────────────────────────────
// 数字键上滑对应的大写数字（壹贰叁肆伍陆柒捌玖零）
local chineseCapitalNums = {
  oneButton: '壹',
  twoButton: '贰',
  threeButton: '叁',
  fourButton: '肆',
  fiveButton: '伍',
  sixButton: '陆',
  sevenButton: '柒',
  eightButton: '捌',
  nineButton: '玖',
  zeroButton: '零',
};

// ── 数字键装配函数 ───────────────────────────────────────────
// 数字键装配：上滑输入大写数字、下滑输入全角数字，并以双徽标展示上下滑对应文本；
// 长按弹出数字变体网格（一壹１①⑴⒈❶…）。
//
// @param {boolean} isDark - 是否为暗黑模式
// @param {object}  btn - 数字键虚拟按键定义（需含 action / swipeDownAction）
// @param {object}  extraParams - 额外参数（如 0 键的高度占比 size）
// @returns {object} 装配完毕的完整数字键配置区块与上下滑提示样式
local numberKeyWithSwipes(isDark, btn, extraParams={}) =
  local upChar = chineseCapitalNums[btn.name];
  local downChar = btn.params.swipeDownAction.character;
  local overridden = btn { params+: { swipeUpAction: { character: upChar } } };
  local upBadgeBtn = { name: btn.name + 'UpBadge', params: { text: upChar } };
  local downBadgeBtn = { name: btn.name + 'DownBadge', params: { text: downChar } };
  local holdGrid = holdSymbols.numberGridStyleName(btn.name);
  local holdParam = if holdGrid != null then { hintSymbolsGridStyle: holdGrid } else {};
  basicStyle.buttonWithTwoBadges(
    isDark,
    overridden,
    upBadgeBtn,
    downBadgeBtn,
    topBadgeLabelUpParams,
    bottomBadgeLabelDownParams,
    holdParam + extraParams
  );

{
  // 布局占比样式
  narrowVStackStyle: narrowVStackStyle,
  wideVStackStyle: wideVStackStyle,
  col23CombinedStyle: col23CombinedStyle,
  top75HStackStyle: top75HStackStyle,

  // 数字键装配
  chineseCapitalNums: chineseCapitalNums,
  numberKeyWithSwipes: numberKeyWithSwipes,
}
