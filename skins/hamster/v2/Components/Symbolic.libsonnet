/**
 * Symbolic.libsonnet
 * 符号键盘（iPhone / iPad 竖屏/横屏通用，isIpad 切换尺寸）
 *
 * 依据官方集合视图文档 https://ihsiao.com/apps/hamster/v3/docs/guides/skins/collection/ ：
 * 使用 categorySymbols 类型集合视图——数据源为 App 内置完整符号库（不支持修改），
 * 布局与内置符号键盘一致（上部符号网格、下部符号分类），外观套用本皮肤液态玻璃样式。
 * 该类型自 v1.5.0 起支持。
 */
local fonts = import '../Constants/Fonts.libsonnet';
local params = import '../Constants/Keyboard.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local colors = import '../Constants/Colors.libsonnet';
local preedit = import 'Preedit.libsonnet';
local toolbar = import 'Toolbar.libsonnet';
local utils = import 'Utils.libsonnet';

// 符号网格区高度：总高的 3/4 给集合视图，1/4 给底部功能行
// （iPhone 224pt 时 1/4 恰为 56pt 行高；iPad 上按比例自适应）
local symbolicGridStyle = {
  name: 'symbolicGridStyle',
  style: {
    ['symbolicGridStyle']: {
      size: { height: '3/4' },
    },
  },
};

local symbolicBottomRowStyle = {
  name: 'symbolicBottomRowStyle',
  style: {
    ['symbolicBottomRowStyle']: {
      size: { height: '1/4' },
    },
  },
};

// 集合视图单元格样式：玻璃键帽背景 + 标准前景文字
// 注意（官方文档）：cellStyle 的 foregroundStyle 只能为字符串样式引用，且只能使用 text 类型
local symbolicCellStyleName = 'symbolicCellStyle';
local symbolicCellForegroundStyleName = 'symbolicCellForegroundStyle';

local symbolicCellStyle = {
  [symbolicCellStyleName]: {
    backgroundStyle: 'alphabeticButtonBackgroundStyle',
    foregroundStyle: symbolicCellForegroundStyleName,
  },
};

local newSymbolicCellForegroundStyle(isDark=false) = {
  [symbolicCellForegroundStyleName]: utils.newTextStyle({
    normalColor: colors.standardButtonForegroundColor,
    highlightColor: colors.standardButtonHighlightedForegroundColor,
    fontSize: fonts.standardButtonTextFontSize,
  }, isDark),
};

// 内置全量符号集合视图（categorySymbols：数据源内置，上下结构）
local symbolicCategoryCollection = {
  name: 'symbolicCategoryCollection',
  params: {
    type: 'categorySymbols',
    insets: { top: 8, left: 6, bottom: 8, right: 6 },
    backgroundStyle: 'systemButtonBackgroundStyle',
    cellStyle: symbolicCellStyleName,
  },
};

// 底部功能行按键
local pinyinReturnButton = {
  name: 'symbolicPinyinReturnButton',
  params: {
    action: { keyboardType: 'pinyin' },
    text: '拼音',
  },
};

local symbolicKeyboardLayout = {
  keyboardLayout: [
    {
      VStack: {
        subviews: [
          {
            HStack: {
              style: symbolicGridStyle.name,
              subviews: [
                {
                  Cell: symbolicCategoryCollection.name,
                },
              ],
            },
          },
          {
            HStack: {
              style: symbolicBottomRowStyle.name,
              subviews: [
                {
                  Cell: pinyinReturnButton.name,
                },
                {
                  Cell: params.keyboard.spaceButton.name,
                },
                {
                  Cell: params.keyboard.backspaceButton.name,
                },
                {
                  Cell: params.keyboard.enterButton.name,
                },
              ],
            },
          },
        ],
      },
    },
  ],
};

local newKeyLayout(isDark=false, isPortrait=true, isIpad=false) =
  local heights = if isIpad then params.keyboard.height.iPad else params.keyboard.height.iPhone;
  local keyboardHeight = if isPortrait then heights.portrait else heights.landscape;
  {
    keyboardHeight: keyboardHeight,
    keyboardStyle: utils.newBackgroundStyle(style=basicStyle.keyboardBackgroundStyleName),
  }
  + symbolicKeyboardLayout
  + {
    // 集合视图定义
    [symbolicCategoryCollection.name]: {} + symbolicCategoryCollection.params,
  }
  + symbolicCellStyle
  + newSymbolicCellForegroundStyle(isDark)

  // 底部功能行
  + basicStyle.newSystemButton(
    pinyinReturnButton.name,
    isDark,
    {
      size: { width: { percentage: 0.12 } },
    } + pinyinReturnButton.params
  )
  + basicStyle.newSystemButton(
    params.keyboard.spaceButton.name,
    isDark,
    params.keyboard.spaceButton.params
  )
  + basicStyle.newSystemButton(
    params.keyboard.backspaceButton.name,
    isDark,
    {
      size: { width: { percentage: 0.12 } },
    } + params.keyboard.backspaceButton.params
  )
  // 回车键：默认普通系统键外观，主提交型文本框/有预编辑时由通知切换为系统蓝
  + basicStyle.newSystemButton(
    params.keyboard.enterButton.name,
    isDark,
    {
      size: { width: { percentage: 0.2 } },
    } + params.keyboard.enterButton.params
  );

{
  new(isDark, isPortrait, isIpad=false):
    local insetsMap = if isIpad then params.keyboard.button.backgroundInsets.ipad else params.keyboard.button.backgroundInsets.iPhone;
    local insets = if isPortrait then insetsMap.portrait else insetsMap.landscape;

    local extraParams = {
      insets: insets,
    };

    preedit.new(isDark)
    + toolbar.new(isDark)
    + symbolicGridStyle.style
    + symbolicBottomRowStyle.style
    + basicStyle.newKeyboardBackgroundStyle(isDark)
    + basicStyle.newAlphabeticButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newSystemButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newAccentButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newEnterButtonIconForegroundStyles(isDark)
    + basicStyle.newCommitCandidateForegroundStyle(isDark, { text: '选定' })
    + newKeyLayout(isDark, isPortrait, isIpad),
}
