// ============================================================
// iOS 27 液态玻璃浮动键盘 · 颜色体系
// 参考画布 440×348 pt；日间高亮乳白玻璃 / 夜间深灰蓝黑玻璃
// ============================================================

// 标签颜色常量定义
local labelColor = {
  primary: {
    light: '#000000F5',
    dark: '#FFFFFFFA',
  },
  secondary: {
    light: '#3c3c4399',
    dark: '#ebebf599',
  },
  tertiary: {
    light: '#3c3c434d',
    dark: '#ebebf54d',
  },
  quaternary: {
    light: '#3c3c432e',
    dark: '#ebebf529',
  },
};

// 候选栏分隔线：液态玻璃候选栏不使用可见分隔线
local separatorColor = {
  light: '#00000000',
  dark: '#00000000',
};

// 键盘外壳背景：保持近似全透明（03 表示约 0.01 的透明度）。
// 液态玻璃的圆角、模糊、遮罩均由 iOS 27 系统浮动键盘层提供，
// 皮肤不自绘外壳，仅保持背景透明度。
local keyboardBackgroundColor = {
  light: '#ffffff03',
  dark: '#00000003',
};

// 普通按键玻璃材质：
// 日间半透明白（约 90%），夜间低透明度白玻璃（约 16%）
local standardButtonBackgroundColor = {
  light: '#FFFFFFE6',
  dark: '#FFFFFF29',
};

// 按压状态只改变材质，不缩放、不位移：
// 日间叠加约 24% 黑色压暗（目标合成色约 #C2BEC0）；
// 夜间提升至约 44% 白色玻璃（明显变亮）
local standardButtonHighlightedBackgroundColor = {
  light: '#0000003D',
  dark: '#FFFFFF70',
};

// 按键极弱内高光边框（≤0.5 pt）
// 按键边框：与按键背景完全一致的颜色与透明度（视觉上无描边）
local buttonBorderColor = standardButtonBackgroundColor;

// 标准按键前景色（字母、空格等），按压时文字颜色保持不变
local standardButtonForegroundColor = labelColor.primary;

local standardButtonHighlightedForegroundColor = standardButtonForegroundColor;

// 按键不使用投影
local standardButtonShadowColor = {
  light: '#00000000',
  dark: '#00000000',
};

// 功能键与普通按键使用同一种玻璃材质，不设传统深色功能键底色
local systemButtonBackgroundColor = standardButtonBackgroundColor;

local systemButtonHighlightedBackgroundColor = standardButtonHighlightedBackgroundColor;

// 系统按键前景颜色
local systemButtonForegroundColor = labelColor.primary;

local systemButtonHighlightedForegroundColor = systemButtonForegroundColor;

// 主题色按键（提交/前往/确认/搜索）可用状态：高饱和主题色，日间夜间同一色值
local accentButtonBackgroundColor = {
  light: '#B5D65A',
  dark: '#B5D65A',
};

// 主题色按键按压：日间主题色压暗（约 78% 不透明），
// 夜间切换为与夜间普通按键一致的透明灰玻璃
local accentButtonHighlightedBackgroundColor = {
  light: '#B5D65AC8',
  dark: '#FFFFFF29',
};

local accentButtonForegroundColor = {
  light: '#FFFFFFFF',
  dark: '#FFFFFFFF',
};

// 主题色按键按压时图标保持高亮白色，不降低透明度
local accentButtonHighlightedForegroundColor = {
  light: '#FFFFFFFF',
  dark: '#FFFFFFFF',
};

// 功能键不可用状态：
// 日间明显比普通白键更暗（约 16% 黑色遮罩）；
// 夜间反而更亮更雾化（约 40% 白色遮罩），依靠图标透明度区分
local disabledButtonBackgroundColor = {
  light: '#00000028',
  dark: '#FFFFFF66',
};

// 不可用图标为低对比度：日间约 15% 黑，夜间约 20% 白
local disabledButtonForegroundColor = {
  light: '#00000026',
  dark: '#FFFFFF33',
};

// 按键底部边缘颜色（液态玻璃不使用立体底边）
local lowerEdgeOfButtonNormalColor = {
  light: '#00000000',
  dark: '#00000000',
};

// 按下状态下，按键底部边缘颜色
local lowerEdgeOfButtonHighlightColor = {
  light: '#00000000',
  dark: '#00000000',
};

// 短按气泡(Hint)背景：与按键一致的玻璃材质
local standardCalloutBackgroundColor = {
  light: '#FFFFFFF7',
  dark: '#FFFFFF33',
};

// 标准按键 Hint 前景色
local standardCalloutForegroundColor = standardButtonForegroundColor;

local standardCalloutHighlightedForegroundColor = {
  light: '#ffffff',
  dark: '#ffffff',
};

// 标准按键 Hint 选中背景色，如长按符号列表中选中的符号背景色
local standardCalloutSelectedBackgroundColor = accentButtonBackgroundColor;

// 标准按键 Hint 边框颜色
local standardCalloutBorderColor = {
  light: '#00000000',
  dark: '#00000000',
};

// 空格键方案标签（如「拼」）的前景色，贴近右下角显示
local spaceButtonLabelColor = {
  light: '#8E8E93E6',
  dark: '#98989EE6',
};

// 预编辑区文字颜色
local preeditForegroundColor = standardButtonForegroundColor;

// 工具栏按钮前景色（候选栏收起按钮等，日间黑/夜间白）
local toolbarButtonForegroundColor = labelColor.primary;

// 工具栏按钮高亮前景色
local toolbarButtonHighlightedForegroundColor = standardButtonForegroundColor;

// 候选字：不设候选项圆角背景与胶囊选中块，高亮背景透明
local candidateHighlightColor = {
  light: '#00000000',
  dark: '#00000000',
};

// 候选文字颜色：日间接近纯黑（约 93%），夜间接近纯白（约 95%）
local candidateForegroundColor = {
  light: '#000000EE',
  dark: '#FFFFFFF2',
};

{
  labelColor: labelColor,
  separatorColor: separatorColor,
  keyboardBackgroundColor: keyboardBackgroundColor,
  buttonBorderColor: buttonBorderColor,
  standardButtonBackgroundColor: standardButtonBackgroundColor,
  standardButtonHighlightedBackgroundColor: standardButtonHighlightedBackgroundColor,
  standardButtonForegroundColor: standardButtonForegroundColor,
  standardButtonHighlightedForegroundColor: standardButtonHighlightedForegroundColor,
  standardButtonShadowColor: standardButtonShadowColor,
  systemButtonBackgroundColor: systemButtonBackgroundColor,
  systemButtonHighlightedBackgroundColor: systemButtonHighlightedBackgroundColor,
  systemButtonForegroundColor: systemButtonForegroundColor,
  systemButtonHighlightedForegroundColor: systemButtonHighlightedForegroundColor,
  accentButtonBackgroundColor: accentButtonBackgroundColor,
  accentButtonHighlightedBackgroundColor: accentButtonHighlightedBackgroundColor,
  accentButtonForegroundColor: accentButtonForegroundColor,
  accentButtonHighlightedForegroundColor: accentButtonHighlightedForegroundColor,
  disabledButtonBackgroundColor: disabledButtonBackgroundColor,
  disabledButtonForegroundColor: disabledButtonForegroundColor,
  lowerEdgeOfButtonNormalColor: lowerEdgeOfButtonNormalColor,
  lowerEdgeOfButtonHighlightColor: lowerEdgeOfButtonHighlightColor,
  standardCalloutBackgroundColor: standardCalloutBackgroundColor,
  standardCalloutForegroundColor: standardCalloutForegroundColor,
  standardCalloutHighlightedForegroundColor: standardCalloutHighlightedForegroundColor,
  standardCalloutSelectedBackgroundColor: standardCalloutSelectedBackgroundColor,
  standardCalloutBorderColor: standardCalloutBorderColor,
  preeditForegroundColor: preeditForegroundColor,
  toolbarButtonForegroundColor: toolbarButtonForegroundColor,
  toolbarButtonHighlightedForegroundColor: toolbarButtonHighlightedForegroundColor,
  candidateHighlightColor: candidateHighlightColor,
  candidateForegroundColor: candidateForegroundColor,
  spaceButtonLabelColor: spaceButtonLabelColor,
}
