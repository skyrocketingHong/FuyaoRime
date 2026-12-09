local params = import '../Constants/Keyboard.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local holdSymbols = import '../Constants/HoldSymbols.libsonnet';
local numericCommon = import 'NumericCommon.libsonnet';
local preedit = import 'Preedit.libsonnet';
local toolbar = import 'Toolbar.libsonnet';
local utils = import 'Utils.libsonnet';

// 横屏数字键盘（iPhone / iPad，isIpad 切换尺寸）。
// 共用的布局占比样式、数字键徽标参数与装配函数统一由 NumericCommon 提供；
// 横屏专属的左右分栏布局与 halfVStackStyle 保留在本文件。

// 横屏专属：左右半屏宽度占比（左侧数字键盘 / 右侧符号键盘）
local halfVStackStyle = {
  local this = self,
  name: 'halfVStackStyle',
  style: {
    [this.name]: {
      size: {
        width: { percentage: 0.45 },
      },
    },
  },
};

// 直接引用 NumericCommon 中存放的跨越横竖屏共用的占比样式配置
local narrowVStackStyle = numericCommon.narrowVStackStyle;
local wideVStackStyle = numericCommon.wideVStackStyle;
local col23CombinedStyle = numericCommon.col23CombinedStyle;
local top75HStackStyle = numericCommon.top75HStackStyle;

// 9 键布局
local alphabeticKeyboardLayout = {
  keyboardLayout: [
    // 左半侧数字键盘
    // 修复：同级只能使用相同类型划分空间，故将根节点由 HStack 修正为 VStack（内部嵌套 HStack），与中右侧保持一致
    {
      VStack: {
        style: halfVStackStyle.name,
        subviews: [
          {
            HStack: {
              subviews: [
          {
            VStack: {
              style: narrowVStackStyle.name,
              subviews: [
                {
                  Cell: params.keyboard.symbolicButton.name,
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
            },
          },
        ],
      },
    },

    // 中间留白
    {
      VStack: {
      },
    },

    // 右半侧符号键盘
    {
      VStack: {
        style: halfVStackStyle.name,
        subviews: [
          {
            Cell: params.keyboard.numericCategorySymbolCollection.name,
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

  + {
    // 集合视图定义
    [params.keyboard.numericCategorySymbolCollection.name]: {

    } + params.keyboard.numericCategorySymbolCollection.params,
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

  // 布局中引用的符号键盘切换键（此前缺失定义）
  + basicStyle.newSystemButton(
    params.keyboard.symbolicButton.name,
    isDark,
    {
      size: { height: '1/4' },
    } + params.keyboard.symbolicButton.params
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
    + halfVStackStyle.style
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
