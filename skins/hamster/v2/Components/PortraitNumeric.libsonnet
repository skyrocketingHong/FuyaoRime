local params = import '../Constants/Keyboard.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local holdSymbols = import '../Constants/HoldSymbols.libsonnet';
local numericCommon = import 'NumericCommon.libsonnet';
local preedit = import 'Preedit.libsonnet';
local toolbar = import 'Toolbar.libsonnet';
local utils = import 'Utils.libsonnet';

// 竖屏数字键盘（iPhone / iPad，isIpad 切换尺寸）。
// 共用的布局占比样式、数字键徽标参数与装配函数统一由 NumericCommon 提供。

// 直接引用 NumericCommon 中存放的共用样式配置（窄/宽纵向栈），以提升可读性和维护性
local narrowVStackStyle = numericCommon.narrowVStackStyle;
local wideVStackStyle = numericCommon.wideVStackStyle;
local col23CombinedStyle = numericCommon.col23CombinedStyle;
local top75HStackStyle = numericCommon.top75HStackStyle;

// 9 键布局方案（摒弃复杂的 HStack 嵌套，使用 VStack 空块占位和组件自身跨列溢出来实现）
local alphabeticKeyboardLayout = {
  keyboardLayout: [
    {
      VStack: {
        style: narrowVStackStyle.name,
        subviews: [
          {
            Cell: params.keyboard.numericSymbolsCollection.name,
          },
          {
            Cell: params.keyboard.returnLastKeyboardButton.name,
          },
        ],
      },
    },
    {
      VStack: {
        style: col23CombinedStyle.name,
        subviews: [
          {
            HStack: {
              style: top75HStackStyle.name,
              subviews: [
                {
                  VStack: {
                    subviews: [
                      {
                        Cell: params.keyboard.oneButton.name,
                      },
                      {
                        Cell: params.keyboard.fourButton.name,
                      },
                      {
                        Cell: params.keyboard.sevenButton.name,
                      },
                    ],
                  },
                },
                {
                  VStack: {
                    subviews: [
                      {
                        Cell: params.keyboard.twoButton.name,
                      },
                      {
                        Cell: params.keyboard.fiveButton.name,
                      },
                      {
                        Cell: params.keyboard.eightButton.name,
                      },
                    ],
                  },
                },
              ],
            },
          },
          {
            HStack: {
              subviews: [
                {
                  Cell: params.keyboard.zeroButton.name,
                },
              ],
            },
          },
        ],
      },
    },
    {
      VStack: {
        style: wideVStackStyle.name,
        subviews: [
          {
            Cell: params.keyboard.threeButton.name,
          },
          {
            Cell: params.keyboard.sixButton.name,
          },
          {
            Cell: params.keyboard.nineButton.name,
          },
          {
            Cell: params.keyboard.spaceButton.name,
          },
        ],
      },
    },
    {
      VStack: {
        style: narrowVStackStyle.name,
        subviews: [
          {
            Cell: params.keyboard.backspaceButton.name,
          },
          {
            Cell: params.keyboard.periodButton.name,
          },
          {
            Cell: params.keyboard.equalButton.name,
          },
          {
            Cell: params.keyboard.enterButton.name,
          },
        ],
      },
    },
  ],
};


local newKeyLayout(isDark=false, isPortrait=false, isIpad=false) =

  local heights = if isIpad then params.keyboard.height.iPad else params.keyboard.height.iPhone;
  local keyboardHeight = if isPortrait then heights.portrait else heights.landscape;

  {
    keyboardHeight: keyboardHeight,
    keyboardStyle: utils.newBackgroundStyle(style=basicStyle.keyboardBackgroundStyleName),
  }

  + alphabeticKeyboardLayout

  + {
    // 集合视图定义
    [params.keyboard.numericSymbolsCollection.name]: {

    } + params.keyboard.numericSymbolsCollection.params,
  }

  + numericCommon.numberKeyWithSwipes(isDark, params.keyboard.oneButton)
  + numericCommon.numberKeyWithSwipes(isDark, params.keyboard.twoButton)
  + numericCommon.numberKeyWithSwipes(isDark, params.keyboard.threeButton)
  + numericCommon.numberKeyWithSwipes(isDark, params.keyboard.fourButton)
  + numericCommon.numberKeyWithSwipes(isDark, params.keyboard.fiveButton)
  + numericCommon.numberKeyWithSwipes(isDark, params.keyboard.sixButton)
  + numericCommon.numberKeyWithSwipes(isDark, params.keyboard.sevenButton)
  + numericCommon.numberKeyWithSwipes(isDark, params.keyboard.eightButton)
  + numericCommon.numberKeyWithSwipes(isDark, params.keyboard.nineButton)
  + numericCommon.numberKeyWithSwipes(
    isDark,
    params.keyboard.zeroButton,
    {
      size: { height: '1/4' },
    }
  )

  + basicStyle.newSystemButton(
    params.keyboard.returnLastKeyboardButton.name,
    isDark,
    {
      size: { height: '1/4' },
    } + params.keyboard.returnLastKeyboardButton.params
  )

  + basicStyle.newSystemButton(
    params.keyboard.spaceButton.name,
    isDark,
    params.keyboard.spaceButton.params
  )

  + basicStyle.newSystemButton(
    params.keyboard.backspaceButton.name,
    isDark,
    params.keyboard.backspaceButton.params,
  )

  + basicStyle.newSystemButton(
    params.keyboard.periodButton.name,
    isDark,
    params.keyboard.periodButton.params,
  )

  + basicStyle.newSystemButton(
    params.keyboard.equalButton.name,
    isDark,
    params.keyboard.equalButton.params,
  )

  // 回车键：默认普通系统键外观，主提交型文本框/有预编辑时由通知切换为系统蓝
  + basicStyle.newSystemButton(
    params.keyboard.enterButton.name,
    isDark,
    params.keyboard.enterButton.params
  );

local extraParams = {
  insets: params.keyboard.button.backgroundInsets.iPhone.landscape,
};

{
  new(isDark, isPortrait, isIpad=false):
    local insetsMap = if isIpad then params.keyboard.button.backgroundInsets.ipad else params.keyboard.button.backgroundInsets.iPhone;
    local insets = if isPortrait then insetsMap.portrait else insetsMap.landscape;

    local extraParams = {
      insets: insets,
    };

    preedit.new(isDark)
    + toolbar.new(isDark)
    + narrowVStackStyle.style
    + wideVStackStyle.style
    + col23CombinedStyle.style
    + top75HStackStyle.style
    + basicStyle.newKeyboardBackgroundStyle(isDark)
    + basicStyle.newAlphabeticButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newAlphabeticButtonHintStyle(isDark)
    + basicStyle.newSystemButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newAccentButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newEnterButtonIconForegroundStyles(isDark)
    + basicStyle.newAlphabeticHintBackgroundStyle(isDark, { cornerRadius: 10 })
    + newKeyLayout(isDark, isPortrait, isIpad)
    // 数字键长按变体网格样式
    + holdSymbols.generateAllNumbers(isDark)
    + basicStyle.newCommitCandidateForegroundStyle(isDark, { text: '选定' }),

}
